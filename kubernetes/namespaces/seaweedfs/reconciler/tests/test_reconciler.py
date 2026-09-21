"""Unit tests for seaweedfs_reconciler.py (stdlib unittest).

Run: python3 -m unittest discover -s k8s/namespaces/seaweedfs/reconciler/tests
Fixtures are real `volume.list` captures from NL on 2026-09-21 (IFRNLLEI01PRD-2850):
  lowdisk    17:25 NL, volume-0 below the 1 % floor: 1451 read-only replicas, 518 GiB garbage
  recovering 18:2x NL, after the first targeted vacuum batch
"""
import gzip
import os
import sys
import unittest

HERE = os.path.dirname(__file__)
sys.path.insert(0, os.path.join(HERE, ".."))
import seaweedfs_reconciler as r  # noqa: E402

GIB = 1024 ** 3


def fixture(name):
    with gzip.open(os.path.join(HERE, "fixtures", name), "rt") as f:
        return f.read()


LOWDISK = r.parse_volume_list(fixture("volume-list-lowdisk-20260921.txt.gz"))
RECOVERING = r.parse_volume_list(fixture("volume-list-recovering-20260921.txt.gz"))
NODES = sorted({x["node"] for x in LOWDISK})


class Parse(unittest.TestCase):
    def test_real_capture(self):
        self.assertEqual(len(NODES), 2)
        self.assertEqual(len(LOWDISK), 2794)
        self.assertEqual(sum(x["read_only"] for x in LOWDISK), 1451)
        v = [x for x in LOWDISK if x["id"] == 1606]
        self.assertEqual(len(v), 2)
        self.assertEqual(v[0]["collection"], "thanos-nl")
        self.assertGreater(v[0]["deleted"] / v[0]["size"], 0.8)

    def test_default_collection_is_empty_string(self):
        self.assertIn("", {x["collection"] for x in LOWDISK})

    def test_garbage_text_fails_closed(self):
        for text in ("", "error: need to run \"lock\" first to continue\n", "Topology volumeSizeLimit:8000 MB\n"):
            with self.assertRaises(r.ParseError):
                r.parse_volume_list(text)


class Plan(unittest.TestCase):
    def test_digs_out_of_the_real_lockout(self):
        # 17:24 NL: volume-0 had 10.9 GB free and was read-only. Explicit-id vacuum of the
        # high-garbage volumes is exactly what recovered it; the plan must select them,
        # and every selected replica must fit.
        free = {NODES[0]: int(10.9e9), NODES[1]: int(17.0e9)}
        ids, st = r.plan_vacuum(LOWDISK, free, 0.5, 1 * GIB, 500)
        self.assertGreater(len(ids), 100)
        self.assertGreater(st["chosen_garbage"], 150 * GIB)
        by = {}
        for x in LOWDISK:
            by.setdefault(x["id"], []).append(x)
        for vid in ids:
            for rep in by[vid]:
                self.assertLessEqual(rep["size"] + 16 * rep["files"] + GIB, free[rep["node"]])

    def test_largest_garbage_first(self):
        free = {n: 500 * GIB for n in NODES}
        ids, _ = r.plan_vacuum(LOWDISK, free, 0.1, GIB, 500)
        by = {}
        for x in LOWDISK:
            by.setdefault(x["id"], []).append(x)
        g = [sum(x["deleted"] for x in by[v]) for v in ids]
        self.assertEqual(g, sorted(g, reverse=True))

    def test_no_room_is_reported_not_silent(self):
        ids, st = r.plan_vacuum(LOWDISK, {n: 0 for n in NODES}, 0.5, GIB, 500)
        self.assertEqual(ids, [])
        self.assertGreater(st["no_room"], 100)
        self.assertGreater(st["no_room_garbage"], 150 * GIB)

    def test_both_replicas_must_qualify(self):
        reps = [
            {"node": "a", "id": 1, "collection": "c", "size": 100, "files": 1, "deletes": 1, "deleted": 90, "read_only": False},
            {"node": "b", "id": 1, "collection": "c", "size": 100, "files": 1, "deletes": 0, "deleted": 5, "read_only": False},
        ]
        ids, _ = r.plan_vacuum(reps, {"a": 10 ** 9, "b": 10 ** 9}, 0.5, 0, 10)
        self.assertEqual(ids, [])

    def test_unknown_node_free_means_no_room(self):
        reps = [{"node": "x", "id": 7, "collection": "c", "size": 100, "files": 1, "deletes": 1,
                 "deleted": 99, "read_only": True}]
        ids, st = r.plan_vacuum(reps, {}, 0.5, 0, 10)
        self.assertEqual((ids, st["no_room"]), ([], 1))

    def test_under_replicated_is_skipped_not_chosen(self):
        # NO 2026-09-21: volume 56 (placement 001, ONE replica, 100 % garbage) was chosen, the
        # master answered "not enough copies" in its own log only, and the prime never landed
        reps = [{"node": "a", "id": 56, "collection": "thanos-no", "size": 1051898208, "copies": 2, "files": 280,
                 "deletes": 280, "deleted": 1051879298, "read_only": False}]
        ids, st = r.plan_vacuum(reps, {"a": 100 * GIB}, 0.02, 0, 10)
        self.assertEqual((ids, st["under_replicated"]), ([], 1))

    def test_replica_placement_parsed(self):
        # NL mixes placement 001 (2 copies) and 000 (1 copy, yet often present on both servers)
        self.assertEqual({x["copies"] for x in LOWDISK}, {1, 2})
        ids, st = r.plan_vacuum(LOWDISK, {n: 500 * GIB for n in NODES}, 0.1, GIB, 5000)
        self.assertEqual(st["under_replicated"], 3)

    def test_cap(self):
        ids, st = r.plan_vacuum(LOWDISK, {n: 500 * GIB for n in NODES}, 0.1, GIB, 7)
        self.assertEqual(len(ids), 7)

    def test_recovered_volume_is_not_chosen_again(self):
        ids, _ = r.plan_vacuum(RECOVERING, {n: 500 * GIB for n in NODES}, 0.1, GIB, 5000)
        self.assertNotIn(1606, ids)


class Effect(unittest.TestCase):
    """A refused vacuum prints nothing and exits 0 (first production run, 2026-09-21: 129
    requests 'processed', 0 compacted). Only the data can tell."""

    def test_silent_refusal_is_zero_effect(self):
        ids = [x["id"] for x in LOWDISK[:50]]
        self.assertEqual(r.vacuum_effect(LOWDISK, LOWDISK, ids), ([], 0))

    def test_real_compaction_is_counted(self):
        # vol 1606 went from ~2.2 GB garbage (lowdisk) to 0 (recovering)
        done, rec = r.vacuum_effect(LOWDISK, RECOVERING, [1606])
        self.assertEqual(done, [1606])
        self.assertGreater(rec, 2 * 10 ** 9)

    def test_only_chosen_ids_are_judged(self):
        done, _ = r.vacuum_effect(LOWDISK, RECOVERING, [])
        self.assertEqual(done, [])


BUCKETS = """
  awx-pg-dumps	size:3019554872	logical:2868988550	chunk:701
  cluster-snapshots	size:121193148	logical:85423800	chunk:64	owner:"admin"
  loki	size:83600000000	logical:63900000000	chunk:9000	quota:157286400000
  thanos-nl	size:258500000000	logical:231600000000	chunk:90000
"""


class Quotas(unittest.TestCase):
    def test_parse_real_format(self):
        b = r.parse_bucket_list(BUCKETS)
        self.assertEqual(set(b), {"awx-pg-dumps", "cluster-snapshots", "loki", "thanos-nl"})
        self.assertEqual(b["loki"]["quota"], 157286400000)
        self.assertIsNone(b["thanos-nl"]["quota"])
        self.assertEqual(b["thanos-nl"]["logical"], 231600000000)

    def test_set_enable_and_leave_matching_alone(self):
        cmds, missing = r.plan_quotas({"thanos-nl": 409600, "loki": 150000}, r.parse_bucket_list(BUCKETS))
        self.assertIn("s3.bucket.quota -name thanos-nl -op set -sizeMB 409600", cmds)
        self.assertNotIn("s3.bucket.quota -name loki -op set -sizeMB 150000", cmds)  # already equal
        self.assertIn("s3.bucket.quota -name loki -op enable", cmds)
        self.assertEqual(missing, [])

    def test_quota_dropped_from_git_is_removed(self):
        cmds, _ = r.plan_quotas({}, r.parse_bucket_list(BUCKETS))
        self.assertEqual(cmds, ["s3.bucket.quota -name loki -op remove"])

    def test_missing_bucket_is_reported_never_created(self):
        cmds, missing = r.plan_quotas({"thanos-gr": 1000}, r.parse_bucket_list(BUCKETS))
        self.assertEqual(missing, ["thanos-gr"])
        self.assertFalse(any("thanos-gr" in c for c in cmds))


FS_CONFIGURE = """> fs.configure
{
  "locations": [
    {"locationPrefix": "/buckets/quota-drill/", "readOnly": true},
    {"locationPrefix": "/buckets/loki/", "readOnly": true},
    {"locationPrefix": "/buckets/gone-but-writable/", "ttl": "7d"},
    {"locationPrefix": "/buckets/thanos-nl/sub/", "readOnly": true}
  ]
}
"""


class OrphanRules(unittest.TestCase):
    def test_only_readonly_rules_of_missing_buckets(self):
        # quota-drill: the exact leftover reproduced on notrf01 21 Sep; loki exists (a live quota);
        # a non-readOnly rule and a sub-path rule are never touched
        self.assertEqual(r.orphan_readonly_rules(FS_CONFIGURE, r.parse_bucket_list(BUCKETS)),
                         ["/buckets/quota-drill/"])

    def test_empty_config(self):
        self.assertEqual(r.orphan_readonly_rules('{\n  "locations": []\n}\n', {}), [])


class Output(unittest.TestCase):
    def test_lock_error_with_rc0_is_an_error(self):
        self.assertTrue(r.output_errors('error: need to run "lock" first to continue\n'))

    def test_already_running_is_benign(self):
        self.assertEqual(r.output_errors("Vacuum is already running\n"), [])

    def test_insufficient_space_is_an_error(self):
        self.assertTrue(r.output_errors("volume 12: insufficient free space for compaction\n"))

    def test_timeout_marker_is_an_error(self):
        self.assertTrue(r.output_errors("\nerror: timed out after 900s (weed lock held elsewhere?)\n"))

    def test_clean_transcript(self):
        self.assertEqual(r.output_errors("> lock\n> volume.deleteEmpty -quietFor=24h -apply\n> unlock\n"), [])


class Drift(unittest.TestCase):
    @staticmethod
    def sts(cmd=None, replicas=1):
        return {"spec": {"replicas": replicas, "template": {"spec": {"containers": [{"command": cmd or []}]}}}}

    def test_chart_style_single_shell_string(self):
        cmd = ["/bin/sh", "-ec", "exec /usr/bin/weed -logtostderr=true volume -port=8080 -minFreeSpacePercent=5 -dir=/data"]
        self.assertEqual(r.floor_from_command(cmd), 5.0)

    def test_matching_is_clean(self):
        self.assertEqual(r.drift_problems(self.sts(["-minFreeSpacePercent=5"]), self.sts(replicas=1), 5.0, 1), [])

    def test_hand_lowered_floor(self):
        p = r.drift_problems(self.sts(["-minFreeSpacePercent=3"]), None, 5.0, None)
        self.assertEqual(len(p), 1)
        self.assertIn("Git says 5", p[0])

    def test_scaled_compactor(self):
        p = r.drift_problems(None, self.sts(replicas=0), None, 1)
        self.assertIn("thanos-compactor", p[0])

    def test_missing_floor_flag(self):
        self.assertTrue(r.drift_problems(self.sts(["/usr/bin/weed", "volume"]), None, 5.0, None))

    def test_expected_parked_is_not_drift(self):
        # GR parks its compactor in Git on purpose: live 0 == Git 0
        self.assertEqual(r.drift_problems(None, self.sts(replicas=0), None, 0), [])


if __name__ == "__main__":
    unittest.main()
