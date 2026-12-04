# Kubernetes Infrastructure — Claude Code Instructions

## Architecture

- **Cluster**: `nlcl01k8s` (ID: 1), K8s **v1.36.3** (upgraded 1.34.2→1.35.7→1.36.3 on 2026-08-16, IFRNLLEI01PRD-2373; etcd 3.6.8, CoreDNS 1.14.2), API at `api-k8s.example.net:6443`
- **Nodes**: 3 control-plane (4 CPU, 8GB) + 4 workers (8 CPU, **10 GiB each, the fixed standard since 2026-09-13**, IFRNLLEI01PRD-2684; they were 8 GiB until 2026-08-24 and then unevenly 16/10/10/12, see `pve/CLAUDE.md` Key VMs), all Ubuntu 24.04.4, IPs 10.0.X.X-12 (CP), .20-23 (workers). Worker placement: node01 pve01, node02+node03 pve03, node04 pve04. **ctrl02 is an LXC, on nl-pve01 since pve02 was powered off (2026-08-25)** (kernel = its host's kernel, 6.17.13-3-pve live 2026-09-13; every kubeadm operation on it needs `--ignore-preflight-errors=SystemVerification`); the other 6 are QEMU VMs (kernels live 2026-09-13: ctrl01/03 7.0.0-28, node01-03 7.0.0-30, node04 7.0.0-31)
- **CNI**: Cilium **v1.20.0** (bumped from 1.19.5 via MR !464 with `REDACTED_d95cbb1b=1.19` + `bpf.datapathMode=veth` pinned — 1.20 defaults datapathMode to netkit-probing "auto"), eBPF, REDACTED_fd61d0fe, VXLAN tunneling, MTU 1350. ⚠ A kube-proxy DaemonSet ALSO exists (kubeadm-managed) despite REDACTED_fd61d0fe — pre-existing, under review
- **Pod CIDR**: 10.0.0.0/16 (NL), 10.1.0.0/16 (GR) — must not overlap for ClusterMesh
- **ClusterMesh**: Connected to GR cluster `grcl01k8s` at 10.0.X.X:2379, mTLS via ExternalSecret from OpenBao

## MCP Tools & Graph Database for K8s Work

| Tool | Use for |
|------|---------|
| `opentofu` MCP | Registry lookups — get correct resource args, provider docs, module schemas |
| `tfmcp` MCP | Local analysis — module dependency graph, resource dependencies, health scoring |
| `codegraph` MCP | **Neo4j Cypher queries** on indexed TF modules, resources, helm releases |
| `tofu graph` | CLI — DOT-format dependency graph (needs `tofu init` first) |

**Before editing any `.tf` file**, use `opentofu` MCP to look up the resource schema.
**Before refactoring modules**, query the dependency graph via `codegraph` MCP's `execute_cypher_query`:

```cypher
-- What breaks if I change cert_manager?
MATCH (m:TFModule)-[:DEPENDS_ON|REFERENCES*1..3]->(c:TFModule {name:"cert_manager"}) RETURN m.name

-- What Helm charts are in monitoring?
MATCH (h:HelmRelease {namespace:"monitoring"}) RETURN h.name, h.chart, h.version

-- Full module dependency chain
MATCH (a:TFModule)-[r:DEPENDS_ON|REFERENCES]->(b:TFModule) RETURN a.name, type(r), b.name
```

**Re-index after TF changes:**
```bash
source /home/claude-runner/.cgc-venv/bin/activate
python3 /home/claude-runner/scripts/tf-graph-indexer.py /home/claude-runner/gitlab/infrastructure/nl/production/k8s --clean
```

**OpenTofu binary:** `/home/claude-runner/.local/bin/tofu` (v1.9.0). Needs `tofu init` before `tofu graph`.

## Deployment Model

- **OpenTofu** manages all K8s resources. Never use `kubectl apply` directly for Atlantis-managed resources.
- **Atlantis** handles plan/apply via MR comments. Always create MRs for `.tf` changes.
- **No plan comment within a few minutes = Atlantis is down**, not slow: check `docker ps` on nlatlantis01 (`pct exec 101100107` on nlpve04; compose = `docker/nlatlantis01/atlantis/`). Both instances crash-looped unnoticed 2026-10-25 → 11-04 (`tofu not found in $PATH` after a watchtower update of `atlantis:latest`, fixed by mounting tofu under its own name, !675). Since 2026-11-04 `AtlantisDown` (probe 0 for 15m) and `AtlantisProbeAbsent` (warning, `estate-alerts.tf` group `atlantis`, blackbox job `atlantis-health`, !677) alert on it (IFRNLLEI01PRD-2983).
- **The cluster token of Atlantis and CI never expires since 1 December 2026** (IFRNLLEI01PRD-3018). It is a Secret-backed service-account token (`type: kubernetes.io/service-account-token`), read from OpenBao at container start: NL `secret/ci/kubernetes` = Secret `kube-system/gitlab-ci-token` (SA gitlab-ci), GR `secret/ci-gr/kubernetes` = `kube-system/atlantis-token` (SA atlantis), NO `secret/ci-no/kubernetes` = `kube-system/ci-deployer-token`. These Secrets, their service accounts and the cluster-admin bindings are hand-made bootstrap objects, NOT in OpenTofu (Atlantis cannot bootstrap its own credential); **deleting the Secret revokes the token**. Root cause of the outage: NL and GR used one-year `kubectl create token` tokens; NL's expired 24 November 2026 and nothing noticed for 7 days (`AtlantisDown` only probes health; `detect_k8s_drift` was red the whole time). A plan failing with `Error: Unauthorized` on every resource = this credential: `kubectl -n kube-system get secret <name>`, compare with OpenBao, `docker restart atlantis`. `Error locating chart ... 500` or `Failed to install provider ... 500` is GitHub/the registry: re-plan.
- **The runner's own kubeconfig (`~/.kube/config`, also what the Kubernetes MCP uses) holds a client certificate `CN=claude-runner, O=kubeadm:cluster-admins` valid to 14 September 2035 for all three contexts** (`kubernetes-admin@kubernetes` = NL, `gr`, `notrf01`), issued 1 December 2026 with `kubeadm kubeconfig user --config <ClusterConfiguration> --client-name claude-runner --org kubeadm:cluster-admins --validity-period 77000h` on a control-plane node of each cluster. Before that it carried copies of each `admin.conf`, which kubeadm reissues for one year only: the NL copy expired 24 November 2026 (the MCP answered 401 for a week, the same day the Atlantis token died) and the GR copy would have on 7 December. A client certificate cannot be revoked: if the runner is compromised, the remedy is rotating that cluster's CA. Backup of the old file: `~/.kube/config.bak-20261201-cert-expiry`.
- **Mirror check holds again since 1 December 2026** (`scripts/k8s-mirror-diff.sh` exit 0 for GR and NO). It had failed since 5 October: NL `d7da6b07` changed canonical `namespaces/monitoring/main.tf` without the twins (ported in GR !188, NO !115), three NO-only Argo CD apps were not on the exemption list, and a `%` in a matched line aborted the script's own `printf`. Run it before the last merge of every canonical change; nothing runs it for you (`k8s_mirror_check` is still not wired).
- **Argo CD** manages 4 apps (bentopdf, pihole, velero, echo-server) from `argocd-apps/`. These auto-sync — push YAML to main. `argocd-apps/velero/` is canonical (byte-identical with GR, incl. the 13-CRD `crds.yaml` pinned v1.17.1); the other three are NL-only (mirror-exempt).
- **State**: GitLab Terraform HTTP backend. Never run `tofu apply` locally.
- **The root is tfvars-driven since 2026-08-16 (mirror campaign):** `main.tf`/`variables.tf`/`providers.tf`/`outputs.tf` are canonical (byte-identical with GR, zero site literals); ALL site values live in `terraform.tfvars` (77 keys, key-set parity with GR asserted by the mirror check); `site-storage.tf` holds the per-site CSI module call (nl-nas01-csi) and is the only mirror-exempt root `.tf` file. `moved.tf`/`imports.tf` were spent and deleted (`imports.tf` came back briefly on 2026-09-12 to adopt the hand-applied `wildcard-ellizg-com` Certificate, then was deleted again in MR !550 — that is the intended lifecycle for an import block, not a file to keep). Secrets stay in Atlantis `TF_VAR_*` env — tfvars values would override them.
- Run `tofu fmt -recursive` before committing — the pipeline enforces formatting.

## GR cluster classification (set 2026-09-20, IFRNLLEI01PRD-2879)

**`gr` is NON-PRODUCTION / best-effort.** No service may depend on it for
availability. It runs on hardware that cannot currently carry a production
guarantee: `gr-pve01` I/O contention stalls the API write path, which drops
leader-election leases, which exits the CSI sidecars (IFRNLLEI01PRD-2878). The
operator decision on 2026-09-20 was to accept that rather than migrate guests,
because the durable fix needs hardware that does not exist yet.

**Exit condition:** new GR hardware. Until then this label stands and the
`DR` label does not.

### What this label costs you, stated plainly

**NL has no DR site.** That is the whole point of writing this down. Older docs
called GR "DR"; a cluster you have classified as volatile is not a DR site, and
holding both labels at once is how a site gets trusted in an emergency it cannot
serve. Root `CLAUDE.md` says `GR, non-production` for this reason.

### Two things still depend on GR, deliberately

The label is "no service may depend on it", not "nothing does". Two **machine**
consumers remain, each an explicit accepted risk rather than an oversight:

| Dependency | What it is | Decision 2026-09-20 |
|---|---|---|
| **Velero replication target** | `seaweedfs-filer-sync` on NL runs `filer.sync -a <NL filer> -b <GR filer>`, bidirectional over `/buckets`, excluding only thanos and loki. **Velero is NOT excluded, so GR holds a replica of NL's backups.** | **ACCEPTED as best-effort.** There is no third site to move it to. Offsite backup is explicitly now a best-effort guarantee, not a hard one. Revisit when GR hardware lands or a third target exists. |
| **Thanos long-range history** | NL's `thanos-query` carries `--endpoint=…thanos-store-gr…` and `…thanos-sidecar-gr…`. | **ACCEPTED.** No explicit `--query.partial-response` flag, so the Thanos default applies: a GR store outage does not error your NL dashboards, it silently truncates them. Read a gap in a long-range NL panel as "GR may be down" before believing the data. |

⚠ **Do not read "GR is experimental" as "GR is idle."** Checked 2026-09-20: GR
Velero holds **20 backups, newest `Completed`**, while NL holds 3 with the newest
two `PartiallyFailed` (the kopia repos of IFRNLLEI01PRD-2793). On the backup axis
GR is currently the healthier of the two. The classification is about the hardware
under it, not about the workload being worthless.

### The pairing that makes the label mean something

A classification with no change in behaviour is just a note. "Non-production"
is what gives you permission to **shrink** GR, and shrinking is the remedy
available without buying hardware, because the contention is workload-driven.
Freezing GR at full workload buys the volatility and none of the relief.

### The one control that makes "leave it alone" safe

Everything else on GR can go quiet, but the replication carrying NL's backups
must not. As of 2026-09-20 it is **completely unmonitored**: `filer.sync` runs
with no `-metricsPort`, no Service, no ServiceMonitor, `prometheus.io/scrape
= "false"`, and a liveness probe of `pgrep -f filer.sync` — which proves the
process exists, not that a single byte is replicating. Same family as Known
Gaps 5a/9/10/12/13/16/17: a signal that reads green is not a working control.

**Done 2026-09-20 (NL !583, GR !163, NO !77):** `REDACTED_5adcfee4` (9327)
+ headless Service + ServiceMonitor, scraped on **NL**, because the cluster that
would otherwise report GR's replication health is the one we just declared
untrustworthy.

**The alert itself was deliberately NOT written.** The first reading off the new
metric contradicted the data (see the filer.sync bullet under Known Issues), so
shipping the obvious rule would have shipped a permanently-firing one. Split out
as IFRNLLEI01PRD-2880; resolve that before adding a rule.

## Mirror contract

THREE `k8s/` trees are a **character-perfect mirror** of one hub form: **NL (the hub)** `infrastructure/nl/production` (gitlab.example.net, project 7), **GR** `infrastructure/gr/production` (gr-gitlab.example.net, project 5), and **NO** `infrastructure/notrf01/production` (gitlab.example.net, project 58, Atlantis instance `Atlantis-no`) — byte-identical except site-unique identifiers, checked hub-pairwise (NL↔GR, NL↔NO). This section is IDENTICAL in all three repos' `k8s/CLAUDE.md`. Every `k8s/` edit falls into exactly one of the four file classes below; know which one before you touch a file.

### File classes

| Class | Files | Rule |
|-------|-------|------|
| **Canonical (byte-identical)** | Every `.tf` under `_core/*` (except the site storage module dirs) and `namespaces/*`; root `main.tf` / `variables.tf` / `providers.tf` / `outputs.tf` / `node-zones.tf`; `argocd-apps/velero/*`; `ci/k8s.yml`; `atlantis.yaml`; `.githooks/pre-commit`; `scripts/k8s-mirror-*` | NO site identifiers in file content — every site value is `var.*` fed from tfvars. Edits MUST be ported to BOTH twins (see THE RULE). |
| **Site values** | root `terraform.tfvars` | The ONLY home of site-unique values. The diff asserts all files carry the **same key set**; values differ per the identifier dictionary. Secrets stay in the Atlantis `TF_VAR_*` env — never in tfvars (tfvars values OVERRIDE env vars). Adding a key in one repo without the twins fails the key-set gate. |
| **Site structural (same name, per-site content)** | root `site-storage.tf` (the per-site storage module call: NL = synology-csi against nl-nas01, GR = democratic-csi against the gr-pve02 ZFS pool, NO = openebs-localpv hostpath on the 160G shared roots); `namespaces/monitoring/scrape-estate.tf` (NL = the estate-wide scrape jobs, GR and NO = stubs defining `estate_scrape_configs = []`) | Deliberately different content behind an identical filename, so `main.tf` (root and monitoring) stays byte-identical. All are on the exemption manifest. Do not "align" them. |
| **Exempt** | Everything listed in `scripts/k8s-mirror-exempt.txt`: the three site storage module dirs, `terraform.tfvars` (key-set-checked instead), the estate/NL-subsystem alert files (`estate-alerts.tf`, `host-pressure-alerts.tf`, `infrastructure-integrity-alerts.tf`, the omoikane/edge/intersite/agentic/meshsat-hub/meshsat-copycat `*-alerts.tf` set), `dashboards.tf` + `dashboards/`, NL-only `argocd-apps/{bentopdf,echo-server,pihole}`, `CLAUDE.md`, `README.md`, `cluster-snapshots/`, `secrets/`, lock/terraform dirs | Every entry MUST carry a reason comment. Removing an entry = claiming the path is now canonical. |

### Tooling

- `scripts/k8s-mirror-diff.sh` (v2, hub-pairwise) + the per-twin identifier maps `scripts/k8s-mirror-map-gr.txt` / `scripts/k8s-mirror-map-no.txt` (twin→NL normalization, longest-match-first) + `scripts/k8s-mirror-exempt.txt` — all of them are themselves canonical and identical in all three repos.
- The script carries a twin table SITE → (checkout path, map file, guard regex). Run locally on the claude-runner host: `scripts/k8s-mirror-diff.sh` (no args = every configured twin whose checkout exists; a missing checkout — e.g. the NO repo before provisioning — is skipped WITH a warning); `scripts/k8s-mirror-diff.sh gr` / `... no` checks one twin. Exit 0 = mirror holds for every twin checked; exit 1 prints the divergence; exit 2 = setup error.
- How it works, per twin: prune exempt paths → normalize twin-form identifiers to NL hub form **only in files that already differ** (canonical files legitimately mention other sites' values in comments and the gatus endpoint union — rewriting them would manufacture divergence) → guard: any twin-form token surviving normalization in a differing file is itself a failure (dictionary gap) → assert tfvars key-set equality → byte-diff.
- CI job `k8s_mirror_check` (stage verify, scheduled + on main k8s changes) is **pending**: it needs `ci/mirror` OpenBao tokens for the cross-instance clone. Until wired, local runs are the proof.

### THE RULE

> **Any edit to a canonical file must be ported to BOTH twin repos the same day, and `k8s-mirror-diff.sh` must exit 0 for every present twin before the LAST merge.**

Corollaries:
- Never introduce a site identifier into a canonical file — hoist it to a variable and put the value in all three tfvars files.
- Pair the MRs: NL-first, twins same day (the campaign convention). One open k8s MR per repo at a time (Atlantis lock).
- A key added to one `terraform.tfvars` must be added to the twins the same day.
- Changes to this section, the maps, or the exempt manifest are themselves canonical edits — port them too.
- During an NL↔GR partition, GR CI cannot authenticate to OpenBao (GR raft minority) — don't merge k8s MRs during tunnel instability. (The NO repo lives on the NL GitLab, so NL↔GR partitions do not block it — but a NO-site overlay outage blocks its Atlantis apply reaching the NO cluster.)

### Identifier dictionary (NL ↔ GR ↔ NO)

The authoritative machine-readable pairs live in `terraform.tfvars` (all three files, same keys) and `scripts/k8s-mirror-map-{gr,no}.txt`. Human summary (NO values are the IFRNLLEI01PRD-2403 plan; the NO repo/cluster is being provisioned):

| Concept | NL | GR | NO |
|---------|----|----|----|
| Cluster name / ID | `nlcl01k8s` / 1 | `grcl01k8s` / 2 | `notrf01cl01k8s` / 3 |
| site / site_code / node_region | `nl` / `nl` / `nl-lei` | `gr` / `gr` / `gr-skg` | `no` / `notrf01` / `no-trf` |
| Node subnet / pod CIDR | 192.168.85.x / 10.0.0.0/16 | 192.168.58.x / 10.1.0.0/16 | overlay loopbacks 10.255.{4,5,7,8,9,10}.11 / 10.2.0.0/16 |
| API endpoint | api-k8s.example.net (VIP .85.5) | gr-api-k8s.example.net (VIP .58.5) | no-api-k8s.example.net (VIP 10.255.11.5) |
| LB pool / BGP peer | .85.64–.126 / ASA 10.0.X.X | .58.64–.126 / ASA 10.0.X.X | none — no ASA (`cilium_bgp_enabled = false`) |
| BGP ASNs | 65001 (k8s) / 65000 (ASA) — **identical NL+GR, NOT site-unique** | same | n/a (BGP gate off) |
| ClusterMesh endpoint (own) | 10.0.X.X:2379 | 10.0.X.X:2379 | none initially (`clustermesh_enabled = false`) |
| Cilium MTU | 1350 | 1350 | 1300 (overlay path) |
| Service FQDNs | unprefixed / `nl-*` (grafana., argocd., nl-prometheus., nl-s3., …) | `gr-*` (gr-grafana., gr-argocd., gr-prometheus., gr-s3., …) | `no-*` (no-grafana., no-argocd., no-prometheus., …) |
| GitLab / project id / Atlantis | gitlab.example.net / 7 / project `k8s` | gr-gitlab.example.net / 5 / project `k8s` | gitlab.example.net / 58 / project `k8s` (Atlantis-no) |
| TF state name | `k8s-production-state` | `k8s-gr-production-state` | `k8s-no-production-state` |
| OpenBao CI role / JWT mount / prefix | `gitlab-ci` / `jwt` / `ci/` | `gitlab-ci-gr` / `jwt-gr` / `ci-gr/` | `gitlab-ci-no` / `jwt` (same NL GitLab issuer) / `ci-no/` |
| ESO auth mount | `kubernetes` | `kubernetes-gr` | `kubernetes-notrf01` |
| NFS | 10.0.X.X:/volume1/k8s | 10.0.X.X:/exports/nfs/k8s | none (`nfs_enabled = false`) |
| Storage classes (backend) | `synology-csi-nl-nas01-iscsi-{retain,delete}` (Synology DS1621+) | `iscsi-ssd-{retain,delete}` (democratic-csi, ZFS on gr-pve02) | `local-hostpath-{retain,delete}` (OpenEBS LocalPV, 160G shared roots) |
| S3 buckets | `loki` / `thanos-nl` / `velero` | `loki-gr` / `thanos-gr` / `velero-gr` | `loki-no` / `thanos-no` / `velero-no` — loki-no/thanos-no on the LOCAL NO SeaweedFS (7 pods run there — audit fix 2026-08-18); velero-no + etcd-snapshots-no on NL S3 (velero BSL s3Url = https://nl-s3.example.net) |
| cert-manager role | issuer (`acme_issuer_enabled = true`: ACME + 22 Certificates, all ECDSA P-384, + PushSecret) | consumer (`false`: ExternalSecret pulls `REDACTED_2812d784`) | consumer (`false`) |
| Estate scrapes / estate alerts | `estate_scrape_enabled = true` + the estate alert files | `false` + stub / exempt (see below) | `false` + stub |
| Gating vars (2403) | clustermesh/bgp/nfs/asa_snmp/thanos_remote/awx all `true`; remote-write receiver `true` (hub) | all `true`; receiver `false` | **all `false`**; `prometheus_remote_write_url` → NL receiver (satellite) |
| Twilio bridge | http://10.0.X.X:9106/alert (nlclaude01) | http://10.0.X.X:9106/alert (grclaude01) | NL bridge over the overlay (http://10.0.X.X:9106/alert) |
| Alertmanager n8n webhook | …/webhook/prometheus-alert | …/webhook/prometheus-alert-gr | …/webhook/prometheus-alert-no |
| Timezone / site name | Europe/Amsterdam / Netherlands | Europe/Athens / Greece | Europe/Oslo / Norway |

### Adding a new module — canonical from day one

1. Author the module byte-identical in ALL repos (`_core/<name>/` or `namespaces/<name>/`) with `main.tf`, `variables.tf`, `outputs.tf`. No site literals — anything site-specific is a module variable.
2. Wire it in the canonical root `main.tf` passing `common_labels` and `var.*` only; declare the vars once in the canonical `variables.tf`; put the per-site values in ALL `terraform.tfvars` files (same key set). If a site cannot run it at all, gate the module call with a `count` on a `*_enabled` var (defaults preserving NL/GR) plus a `moved {}` block so existing state maps to `[0]` — the nfs_provisioner/awx pattern.
3. If it can only ever run on one site (an estate subsystem), do NOT half-mirror it: give it its own file, add that file to `scripts/k8s-mirror-exempt.txt` with a reason, and give the other sites a stub only if a canonical file references it (the `scrape-estate.tf` pattern).
4. Run `scripts/k8s-mirror-diff.sh` before any merge; NL MR first, twin MRs same day.

### The estate-alerts / scrape-estate NL-only pattern (why: double-fire)

Estate-wide subsystems (edge VPS, omoikane, PVE hosts, DMZ, chatops, agentic platform, …) are scraped and alerted from exactly **one** Prometheus — NL's. Mirroring those scrape jobs or alert rules to GR would fire every estate alert twice: two YT issues, two Matrix posts, two pages per event. Therefore:

- `namespaces/monitoring/scrape-estate.tf` is site-structural: NL's copy defines `local.estate_scrape_configs` (the estate jobs); GR's and NO's copies define `[]`. `namespaces/monitoring/main.tf` concatenates it unconditionally and stays byte-identical.
- The estate/NL-subsystem alert files (`estate-alerts.tf` + the omoikane/edge/intersite/agentic/etc. `*-alerts.tf` set) exist only in the NL repo and are on the exemption manifest. `estate-alerts.tf` gained `REDACTED_50695a0e` on 2026-08-23 (>7d, all estate node-exporter jobs): a node_exporter textfile gauge has NO staleness of its own — a dead producer's `.prom` is re-served forever, so Prometheus shows month-old values with fresh timestamps, which reads as healthy rather than absent. Found when a YouTrack-hygiene gauge served `open=433` for 28 days while the truth was 85. `meshsat-copycat-alerts.tf` carries its own `REDACTED_b1217418` for the same reason: it keys on the script's own `*_last_run_timestamp_seconds` rather than trusting file mtime.
- `host-pressure-alerts.tf` and `infrastructure-integrity-alerts.tf` are ALSO exempt for a different reason: they key on PVE `node_exporter` / `pve_wedge` / `asa_binding` series that GR's Prometheus does not scrape — on GR they would be can-never-fire rules (worse than absent). If GR PVE exporters ever land, revisit with var-driven targets.
- Cluster-local alerts ARE mirrored and canonical: `custom-alerts.tf` (17 rules — the 17th is `REDACTED_16872a9b`, 2026-09-20 IFRNLLEI01PRD-2874, in its own `custom-node` group: a cordoned node was unreportable because nothing referenced `kube_node_spec_unschedulable` and kube-prometheus ships no such rule, so nlk8s-node01 sat `Ready,SchedulingDisabled` for 32 h; the 16th is `REDACTED_50666b71`, OMOIKANE-1657 2026-08-23: an Argo Application whose `syncPolicy.automated` is removed still reads Synced/Healthy while merges stop deploying, which `ArgocdAppOutOfSync` is structurally blind to until the next merge; note both Argo rules were DECORATIVE until the same MR added the argocd metrics Services + ServiceMonitors — Prometheus held zero `argocd_*` series), `seaweedfs-write-path-alerts.tf` (3), `velero-backup-alerts.tf` (6) — byte-identical, firing per-site against each cluster's own Prometheus.

## Module Structure

```
k8s/
├── main.tf              # Root orchestrator — CANONICAL, all module calls var-driven
├── variables.tf         # CANONICAL union var set (122 vars, declared once each)
├── providers.tf         # CANONICAL — Kubernetes + Helm providers (~> 3.2.0 both)
├── outputs.tf           # CANONICAL — var-driven deployment summary
├── node-zones.tf       # CANONICAL — topology.kubernetes.io/zone from var.node_zones
├── site-storage.tf      # SITE FILE — nl-nas01-csi module call (GR: democratic-csi)
├── terraform.tfvars     # SITE FILE — ALL site values (77 keys, key-set parity with GR)
├── _core/               # Platform infrastructure modules (all canonical except the CSI dir)
│   ├── cilium/          # CNI, BGP, ClusterMesh, SPIRE mTLS, Hubble
│   ├── tetragon/        # eBPF security monitoring (observe-only)
│   ├── ingress-nginx/   # Hardened ingress 4.15.1 (ModSecurity WAF → stdout, HSTS, headers)
│   ├── cert-manager/    # ONE canonical module, role-gated: NL = issuer (acme_issuer_enabled=true —
│   │                    #   ACME DNS-01/Cloudflare, the Certificate fleet, PushSecret to OpenBao)
│   ├── external-secrets/# ClusterSecretStore "openbao" (inline caBundle), auth mount "kubernetes"
│   ├── cnpg-operator/   # CloudNativePG DB-tier operator — canonical, gated `cnpg_enabled`
│   │                    #   (notrf01 true; NL/GR count=0 no-op). Operator+CRDs only; Cluster CRs app-tier
│   ├── nfs-provisioner/ # StorageClass "nfs-client" → 10.0.X.X:/volume1/k8s — SC chart-managed
│   │                    #   (helm-adopted 2026-08-16; do NOT flip storageClass.create back to false)
│   ├── nl-nas01-csi/ # SITE MODULE — Synology DS1621+ iSCSI CSI (retain + delete classes)
│   ├── gitlab-agent/    # GitLab K8s agent 2.28.0
│   ├── REDACTED_d97cef76/ # Vendored chart (upstream archived)
│   └── pod-disruption-budgets/ # CoreDNS + Metrics Server PDBs (selector per-site var)
├── namespaces/          # Application namespace modules (all canonical)
│   ├── monitoring/      # REDACTED_d8074874 79.12.0, Thanos v0.42.4, Goldpinger, BGPalerter, SNMP
│   │                    #   canonical rules: custom-alerts.tf + seaweedfs-write-path (only where seaweedfs_enabled) + velero-backup
│   │                    #   NL-ONLY (mirror-exempt): estate-alerts.tf + the estate/omoikane/edge
│   │                    #   *-alerts.tf set, dashboards.tf; scrape-estate.tf = NL estate scrape jobs
│   │                    #   (GR carries an empty stub of the same file)
│   ├── logging/         # Loki 6.55.0 (single-binary, S3 via the crypt gateway) + Promtail (syslog)
│   ├── seaweedfs/       # local S3 store: seaweedfs_enabled = false on ALL sites since 2026-09-25 (retired); module kept for a future site
│   ├── argocd/          # Argo CD chart 7.7.10 (2 server + 2 repo-server replicas on NL)
│   ├── awx/             # AWX Operator (Postgres on iSCSI static PV, projects on NFS "projects")
│   ├── gatus/           # Status page v5.36.0 (endpoint union — monitors BOTH sites' services)
│   └── well-known/      # RFC 8615 security.txt, multi-domain, Certificate + CNP
└── argocd-apps/         # Argo CD application manifests (YAML, not OpenTofu)
    ├── bentopdf/        # PDF converter (NL-only, mirror-exempt)
    ├── echo-server/     # HTTP echo at echo.example.net (NL-only, mirror-exempt)
    ├── pihole/          # DNS ad-blocker with Cilium network policy (NL-only, mirror-exempt)
    └── velero/          # CANONICAL — backup (daily 2AM TTL 336h + weekly Sun 3AM TTL 1440h,
                         #   excludedNamespaces incl. seaweedfs; crds.yaml 13 CRDs pinned v1.17.1)
```

## Key Conventions

### Adding a new Atlantis-managed module
1. Create directory under `namespaces/<name>/` with `main.tf`, `variables.tf`, `outputs.tf`
2. Add module call in root `main.tf` passing `common_labels` and any required variables
3. Create MR — Atlantis will comment the plan. Comment `atlantis apply` after review.

### Adding a new Argo CD application
1. Create directory under `argocd-apps/<name>/` with `application.yaml` + K8s manifests
2. Push to main — the `bootstrap_argocd_apps` CI job applies the Application CR
3. Argo CD auto-syncs the manifests. Use `syncPolicy.automated` with `prune: true` and `selfHeal: true`.

### Storage class selection
- **NFS (`nfs-client`)**: Shared/low-IOPS workloads (Grafana dashboards, Pi-hole config, AWX projects, SPIRE data)
- **Synology iSCSI (`REDACTED_b280aec5`)**: Databases, metrics, stateful workloads (Prometheus, Loki, Postgres, Thanos)
- **Synology iSCSI (`...-delete`)**: Ephemeral stateful data (Alertmanager, Gatus)
- Use `-retain` for anything that should survive PVC deletion. Use `-delete` for replaceable data.

### Secrets
- All K8s secrets come from OpenBao via ExternalSecret resources (1h refresh)
- ClusterSecretStore name is `openbao` — reference it in all ExternalSecret specs
- OpenBao paths follow `secret/k8s/<namespace>/<secret-name>` or `secret/k8s/shared/` for cross-namespace
- cert-manager pushes the wildcard cert to OpenBao via PushSecret for GR cluster consumption
- **Private keys rotate at every renewal (since 5 November 2026):** cert-manager v1.17.1 defaults `privateKey.rotationPolicy` to `Never`, which re-signs the old key (DMZ key files for cubeos.app and meshsat.net were unchanged since February and March 2026). Every Certificate this repo declares now sets `Always`: the six EU-only ones via !680, reissued at once with `cmctl renew` (operator-approved) because their keys had sat on txhou01vps01 (IFRNLLEI01PRD-2242); the other 17 via !681, each rotating at its next natural renewal (first batch 11 November 2026, last 22 December). A new Certificate block MUST carry `privateKey = { algorithm = "ECDSA", size = 384, rotationPolicy = "Always" }`: all 24 Let's Encrypt Certificates (22 in `_core/cert-manager/main.tf` + `gatus-tls` + `well-known-tls`) are ECDSA P-384 since 4 December 2026 (IFRNLLEI01PRD-3024), the strongest key Let's Encrypt issues for; leaves chain YE1/YE2 → Root YE → ISRG Root X2, cross-signed by ISRG Root X1 (no consumer needed a change; Proxmox, DSM, Pi-hole and Proxenos were pre-flighted with a same-names P-384 certificate). Classical hardening only: a certificate signature has no harvest-now exposure, so this is not post-quantum protection. Pre-checks that made this safe: no TLSA records in any zone, MeshSat SPKI pinning is opt-in and unset, every cert-sync playbook ships the key with the cert. The notrf01 internal CA (`meshsat-internal-ca`) keeps its key on purpose: rotating a CA key breaks every leaf it signed.

## BGP & Networking

- Cilium BGP: local ASN 65001 peers with ASA firewall at 10.0.X.X (ASN 65000)
- LB-IPAM pool: 10.0.X.X–10.0.X.X
- Current LB allocations: .64 (ingress-nginx), .65 (hubble-relay), .66 (pihole-dns-tcp), .67 (pihole-dns-udp), .68 (promtail-syslog), .69 (clustermesh-api)
- BGP timers: hold 90s, keepalive 30s
- Ingress real-IP trusted from: CH edge (198.51.100.X/32), NO edge (198.51.100.X/32), internal (10.255.2-3.0/24)

## Security Stack (all observe/detect-only, not blocking)

- **Tetragon**: 5 TracingPolicies defined, 3 enabled (sensitive file access, privilege escalation, kubectl exec); process exec + network connections disabled (noise) — flags identical on both sites (canonical module + root call)
- **ModSecurity WAF**: DetectionOnly mode with OWASP CRS on ingress-nginx
- **SPIRE mTLS**: Cilium mutual TLS for pod-to-pod REDACTED_6fa691d2
- **Cilium Network Policies**: Applied to pihole, logging, gatus, well-known namespaces

## Monitoring & Observability

- **Prometheus**: 2 replicas, 200Gi each, site label `nl`. **Hub for notrf01's remote-write** (`enableRemoteWriteReceiver`, via `nl-prometheus.example.net` → ingress-nginx). ⚠ The unfiltered satellite stream (545k series) OOM-looped both replicas at their 6.5Gi limit within a day of the 08-18 cutover (8GB nodes — the limit cannot go higher); since 2026-08-20 the **sender drops `__name__=~".+_bucket"`** (writeRelabelConfigs in the canonical satellite overlay, MRs !494/NO!10/GR!108) — hub keeps `_sum`/`_count` (rates/means fine, cross-site quantiles gone; notrf01's local Prometheus retains full resolution). Head ≈630k post-fix; if OOMs recur, extend the sender drop list — do NOT raise the limit. **Retention is `24h` / `50GB` locally** (verified live 2026-07-30) — long-term storage is Thanos's job, not Prometheus's. The multi-year retention this line used to claim was never true of the local TSDB and misled a capacity investigation on 2026-07-30: a growth query against `prometheus-operated` returned nothing beyond 24h and had to be re-run against `thanos-query:9090`. **For any history older than a day, query Thanos.**
- **Thanos**: **v0.42.4** (bumped from v0.37.2 in the 2026-08-16 mirror campaign, batch 3c) — Query (2 replicas) + Store (2 replicas, S3 via the crypt gateway, now with a startupProbe: a v0.42 index re-sync got probe-killed on GR without it) + Compactor. Bucket `thanos-nl`. GR store reached via ClusterMesh.
- **Grafana**: 2 replicas, NFS-backed (20Gi). Datasources: Prometheus (local), Thanos (cross-site), Loki (logs), OpenObserve (read-only; credential via ExternalSecret `monitoring-openobserve-ro` ← OpenBao `secret/REDACTED_17ddacf8` + Grafana `$__file` provider — the plaintext password that sat in `monitoring/main.tf` left git in the 2026-08-16 campaign, D28; rotation of the credential itself is a pending follow-up). 10 custom dashboards provisioned via sidecar ConfigMaps (`grafana_dashboard=1` label) — 6 managed by OpenTofu in `dashboards.tf`, 4 via kubectl. Dashboard JSON source files in `namespaces/monitoring/dashboards/`. Never import dashboards via Grafana UI — they don't survive pod restarts.
- **Loki**: Single-binary, 100Gi iSCSI, retention NL 14 d / GR 30 d / NO 7 d, chunks on Hetzner via the crypt gateway (all sites since 2026-09-25). Retention is only real while `LokiRetentionNotRunning` (tier 1) is quiet: until 2026-09-21 it had NEVER succeeded on NL or GR (see the reclaim-hardening bullet under Known Issues)
- **Promtail**: Syslog receiver on LB .68:514 — all Docker containers send logs here
- **BGPalerter**: Monitors the AS214304 prefix for hijacks, route leaks, RPKI invalidity. **NL ONLY since 2026-09-20** (`bgpalerter_enabled`, GR/NO at `replicas 0`): all three clusters watched the *same* single prefix via the *same* global RIS Live feed and mailed the *same* address, so extra copies added no coverage and tripled every notification — the same single-site rule as `estate_scrape_enabled`. Gated on `replicas` not `count`, so re-enabling a site is a one-word tfvars flip with no state moves.
  ⚠ **Its syslog reporter MUST stay `transport: udp`.** BGPalerter 2.0.1 binds its syslog `error`/`close` handlers with `function` instead of an arrow, so `this.logger` is undefined; `syslog-client` arms a 10 s idle timeout on a TCP socket and the resulting uncaught TypeError exits the process **about 10 s after every alert it sends**. That crash-looped all three clusters for 2h20m on 2026-09-19 (54 mails). IFRNLLEI01PRD-2873.
  ⚠ **Image is pinned by DIGEST** (`sha256:7716926952c431ba...`), not by tag. The `v2.0.1` tag is a *different build* (`sha256:c65a1942...`), so "tidying" the pin to that tag silently swaps the running image.
- **Goldpinger**: DaemonSet for cross-node connectivity/latency testing
- **SNMP Exporter**: Polls Cisco ASA for BGP + IPsec metrics

## Cluster Snapshots

- Auto-generated daily by `k8s-cluster-snapshot.sh v3.1.0` at 03:00 UTC
- `cluster-snapshots/latest.md` — current state
- `cluster-snapshots/cluster-context-lite.md` — 3K token summary for quick troubleshooting
- `cluster-snapshots/cluster-context-full.md` — 10K token deep analysis
- `cluster-snapshots/history/` — 130+ daily snapshots since 2025-11-27
- Read `cluster-context-lite.md` first when debugging cluster issues

## Alert Pipeline

Prometheus alerts (391 rules across 65 groups live 2026-07-30 — the old "163/13 custom" figure is stale; custom rules live in `namespaces/monitoring/*.tf`) are routed via:

```
Prometheus → Alertmanager → webhook POST to n8n
    ↓
n8n Prometheus Alert Receiver (24 nodes, ID: CqrN7hNiJsATcJGE)
    ↓ (dedup by alertname:namespace, all non-info alerts triaged)
Matrix #infra-nl-prod notification
    ↓
OpenClaw k8s-triage.sh (creates YT issue, kubectl investigation, posts findings)
    ↓ (critical alerts auto-escalated)
Claude Code L3 (reads YT comments, plans fix, waits for human approval)
```

**Custom alert rules — split in the 2026-08-16 mirror campaign (batch 3a, MR !469):**
- `custom-alerts.tf` (CANONICAL, byte-identical with GR, 15 rules): ContainerOOMKilled, REDACTED_879bd353, REDACTED_02123891, REDACTED_a8a7eee8, REDACTED_67797f17, CiliumAgentNotReady, REDACTED_b94e0389, REDACTED_e52ce3d8, NFSMountStale, NFSMountHighLatency, ArgocdAppDegraded, ArgocdAppOutOfSync, HighPodRestartRate, PodCrashLoopBackOff (adopted from GR), NodeOOMKill (host-level kernel OOM — catches non-pod/compose OOMs, IFRNLLEI01PRD-2414), **REDACTED_16872a9b** (`kube_node_spec_unschedulable == 1` for 30m, group `custom-node`, IFRNLLEI01PRD-2874 — 30m is deliberately longer than a kubeadm-upgrade or PVE-migration drain so planned maintenance does not alert; invert-tested before shipping: the metric read 19 series all 0 while `max_over_time(...[2h]) == 1` returned exactly the cordoned node).
- `estate-alerts.tf` (NL-ONLY, mirror-exempt, 7 rules): Pacemaker×2, OmoikaneClamav×2, OmoikaneRestic×2, REDACTED_febdf887 — moved out of custom-alerts.tf so the latter could go canonical. Since grown (REDACTED_50695a0e, SynoNas×3, TerritoryGrounder×2, ...); 3 October 2026 added group `custom-frigate` (Frigate×4, fed by NL estate job `frigate-recording`, IFRNLLEI01PRD-2913); 4 October 2026 added group `custom-homeassistant` (REDACTED_8931647b + MetricAbsent, fed by `native/haha/ha-recorder-exporter/` via `REDACTED_84f96d5e`, MR !612, IFRNLLEI01PRD-2402).
- `meshsat-copycat-alerts.tf` (NL-ONLY, mirror-exempt, 1 ScrapeConfig + 8 rules, MESHSAT-984): outside-in watch of the meshsat.info copycat and the GitHub endpoint it advertises a curl-to-root-shell installer from. **The expressions are INVERTED against every other rule here: they alert when a URL that is currently 404 STARTS returning 200**, which needs no blackbox module change because `probe_http_status_code` is exported even when `probe_success` is 0. That was deliberate, see the blackbox caveat below. Paired with `meshsat-copycat-watch.py` (claude-gateway, cron on nlclaude01) whose textfile gauges cover the case a status probe cannot: they can change the install URL, or move forge. **This set carries `tier=1` and the two payload rules carry `page=sms`, diverging from the omoikane/meshsat-hub outside-in sets which say "No SMS by design"** — owner decision, because it fires essentially never and the first hours are when reporting to Safe Browsing and the registry does the most good.
- **BLACKBOX CAVEAT (MESHSAT-985, open).** All outside-in probing here (`omoikane-public`, `meshsat-hub-public`, `meshsat-copycat`) goes through ONE blackbox exporter that is **not managed by this repo and not in git at all**: a hand-run Docker container on nlclaude01 (`prom/blackbox-exporter:latest`, `10.0.X.X:9115`, no volume mount, no compose file). Its `/etc/blackbox_exporter/config.yml` exists only in the container's writable layer, and the MeshSat mTLS modules (`tls_sni_mqtt_hub`, `tls_sni_reticulum`, `tls_hello_reticulum`) were written straight into the running container on 2026-09-08. **A `docker rm` and recreate silently loses them and three alert sets go dark.** Prefer expressions that work with the stock `http_2xx` module over adding a module, until MESHSAT-985 puts this under version control.
- `REDACTED_77004c38-alerts.tf` (NL-ONLY, mirror-exempt, 3 rules, IFRNLLEI01PRD-2950): the notrf01 etcd peer link as the hub sees it in the remote-written series. `REDACTED_d7c59693` (tier 1 ntfy: a member cannot deliver raft messages to a peer, the signature of the 21 October 2026 Terrahost loss that took the hub down on all three edges), `REDACTED_6c595701` (warning), `REDACTED_8f6d2964` (the negative control). NL-only because the NO satellite evaluates the stock `etcd` group itself and would fire the same event twice.
- The 3 legacy counter-based Velero rules were DELETED (documented-broken: `increase(velero_backup_partial_failure_total[1h])` resets on pod restart and measured 0 across a week of PartiallyFailed backups). Velero coverage = the 6 gauge-based rules in `velero-backup-alerts.tf` (canonical).

**Triage policy:** All non-info alerts trigger triage (no whitelist). Dedup by `alertname:namespace` prevents duplicate YT issues. Noisy alerts should be silenced in Alertmanager, not filtered in the receiver.

**YT custom fields set by k8s-triage.sh:** Hostname, Alert Rule, Severity, Namespace, Pod, Alert Source (`Prometheus`).

### Paging surface — what actually reaches the phone (ntfy-first since 2026-08-25)

**The phone channel is ntfy** (topic `alrt-tier1` on the Matrix-stack ntfy at nl-matrix01, real auth since infra !518); **Twilio SMS fires ONLY for the ULTRA-urgent allowlist** (`page = "sms"` label) + the bridge's own dead-men + a capped ntfy-down fail-over. Runbook: claude-gateway `docs/runbooks/paging-ntfy.md`.

1. **Alertmanager → paging bridge** (`page-tier1` receiver → `http://10.0.X.X:9106/alert` on nlclaude01; GR mirror `http://10.0.X.X:9106/alert`). The route still matches **`tier = 1` AND `severity = critical`** (`group_wait 10s`, `repeat 1h`, `continue = true` so alerts also reach Matrix/YT). Every match → ntfy urgent push (edge-triggered, one push per firing episode); **SMS additionally iff the rule carries `page = "sms"`**. Stock kube-prometheus rules carry no `tier` label → never page.
2. **Alertmanager `Watchdog` → `page-heartbeat`** (`/heartbeat`, repeat 2m) — feeds the bridge's per-site Prometheus dead-man (`PrometheusHeartbeatLost`: ntfy always, SMS only for the bridge's own site).
3. **Gatus → ntfy natively** (`gatus/main.tf`, `alerts = local.ntfy_enabled ? [...]`, provider `ntfy`, token via the `gatus-ntfy` Secret from `TF_VAR_gatus_ntfy_*` in Atlantis's env / OpenBao `ci/gatus-ntfy`). **Twilio + the dead GitLab-pipeline provider are REMOVED** from Gatus. NL-only; GR/NO `alerting = null` (deliberate).

**Current paging population:**

| Channel | Alerts |
|------|--------|
| ntfy only (`tier=1`+`critical`) — **11 listed here; the grep below found 25 on 21 October 2026, plus `REDACTED_d7c59693` (the notrf01 etcd peer link, IFRNLLEI01PRD-2950)** | `REDACTED_06ec64ac`, `REDACTED_c39c23d4`, `REDACTED_e67edccb`, `REDACTED_578414e4`, `EdgeWafNotEnforcing`, `EdgeWafNotWired`, `EdgeCrowdSecDown`, `REDACTED_22590886`, `WgRelaySetEmpty`, `WgRelayRefreshStale` (the CH/NO WireGuard entrance, 2026-10-08, IFRNLLEI01PRD-2924), `REDACTED_8f08474c` (GR family phone call open > 2 h, operator limit 4 October 2026; expect about one a week), `GaleraNoPrimary` (2026-11-07, NL-only, IFRNLLEI01PRD-2992) |
| ntfy + SMS (`page="sms"`) — **3 listed here; the grep below found 6 on 21 October 2026, plus `MeshSatBackendDown`** | `PVEPmxcfsWedged`, `REDACTED_57cdabcd` (both restored 2026-08-25), `IntersiteBGPPartition` (newly tiered — a total NL↔GR partition finally pages), `MeshSatEdgeDown` (one edge, owner 2026-09-14) and since 21 October 2026 `MeshSatBackendDown` (a leg dead on EVERY edge = the Norway backend; `MeshSatEdgeDown` now fires only while another edge still serves the leg, so a backend outage is one page, not three pointing at the wrong VPS, IFRNLLEI01PRD-2950) |
| Gatus → ntfy — **4** | `NL Kubernetes API`, `FISHA file01`, `FISHA file02`, `Home Assistant` |
| Bridge-internal SMS | `PagingPushDown` (ntfy probe dead ×3), own-site `PrometheusHeartbeatLost`, fail-over (cap 3/h) |
| **ntfy quiet topic `alrt-quiet` (`tier="2"`+`critical`, since 2026-09-23)** — never rings, never SMS | `ThanosCompactHalted`, `REDACTED_4c435e3b`, `LokiRetentionNotRunning`, `REDACTED_875a0962` (standing "reclaimer dead-man" conditions, moved off tier 1 after the 09-22/23 storm), `PVEBMCCriticalEvent` (2026-11-07, fires after a hung host is back), plus the pre-existing tier-2 PVE rules |
| **ntfy tier 1, storage (2026-09-21/23)** | `REDACTED_47595c82` (per-server write probe, the ROOT alert), `REDACTED_8ea3848e`, `REDACTED_cc66fa91`, `SeaweedFSWillFillSoon`, `REDACTED_439f78b0`, `REDACTED_b3f2fec6`, `REDACTED_8e8e28d2` — **inhibited to ONE page per incident**: while any of the first three fires, every other `category=~"storage-.*"` alert of that site is muted, and `NotWritable` mutes the other two |

**Bridge semantics since 2026-09-23 (IFRNLLEI01PRD-2850):** one push per firing episode, NO timed re-page while an alert keeps firing (it used to re-page every 6 h: four standing conditions = 16 pushes/day), a re-fire after a resolve pages only if 6 h (`PAGING_REPAGE_S`) passed since the last page, resolves are silent (priority 2). Between 21 Sep 23:07 and 23 Sep 20:36 the old logic sent 61 pushes for seven alerts that were one fault (volume-0 `emergency_ro`), and the operator disabled the app. A pager that rings for consequences gets switched off before the cause is found. Runbook: claude-gateway `docs/runbooks/paging-ntfy.md`.

**26 alerts stay non-paging** (marker `# tier = "1"  # not tier-1 by operator decision 2026-08-25 …`): `severity` stays `critical` → Matrix + YouTrack triage only. The operator explicitly declined restoring them (2026-08-25). To promote one to ntfy paging: uncomment its `tier = "1"`; to make it ULTRA add `page = "sms"`. `severity = "critical"` alone does **not** page; the `tier` label is the gate.

Bridge self-monitoring: `PagingBridgeStale` + `PagingPushDown` in `agentic-health-alerts.tf` (critical, deliberately **untiered** — a dead bridge can't page through itself; NL-scoped because nothing scrapes the GR bridge's textfile metrics yet).

⚠ **`REDACTED_880627c0` is defined in two files** (`agentic-health-alerts.tf` +
`scheduled-reboot-alerts.tf`) — change both or they drift. Alertmanager dedups by `alertname`,
so a live duplicate pages once, but it is a config smell worth collapsing.

To re-audit the paging surface: grep the custom rule files for `tier = "1"` co-located with
`severity = "critical"` (a header-comment mention does not count) and for `page     = "sms"`,
plus the `alerts = local.ntfy_enabled` blocks in `gatus/main.tf`.

## Off-estate object storage: Hetzner behind the crypt gateway (since 2026-09-23)

**Rule (operator, permanent): nothing reaches Hetzner unencrypted, now or for any future
consumer, and exactly one Hetzner credential exists in the estate, held only by the gateway.**
Backups, metrics history and logs left nl-s3 (IFRNLLEI01PRD-2850, Known Gap 29 in root CLAUDE.md)
for Hetzner Object Storage fsn1 (project `nuclearlighters`, bucket `estate-crypt-fsn1`) through the
canonical module `namespaces/backup-gateway` (rclone `serve s3` over a `crypt` remote, 2 replicas
NL/NO, 1 GR). Consumers talk plain S3 to `http://backup-gateway.backup-gateway.svc.cluster.local:8080`
(path-style) with the gateway's LOCAL key pair (OpenBao `REDACTED_218b2888`); the Hetzner
credential (`REDACTED_5fad4bd0`) and the crypt key (`REDACTED_0f78fd04`) are readable
ONLY by OpenBao role `backup-gateway` through ClusterSecretStore `REDACTED_336e5cad`, and the
general ESO policy carries an explicit deny on both. One shared crypt key for all sites; escrow =
OpenBao + Vaultwarden note "Hetzner estate object storage". Losing the crypt key loses every backup.

| Consumer | Where it points since 2026-09-23 |
|---|---|
| Velero (all sites) | BSL `hetzner` (default) via the gateway, bucket name unchanged; old BSL `default` read-only with `velero-s3-credentials-legacy` until its backups expire |
| CNPG barman: omoikane-main, litellm, meshsat-hub-main, meshsat-tak-main (NO), seaweedfs-filer-meta (all) | `endpointURL` = gateway; `cnpg-barman-creds` / `REDACTED_073f5849` from `REDACTED_218b2888` |
| Thanos (NL, NO) | `thanos_s3_endpoint` / `thanos_s3_secret_path` tfvars = gateway; GR stays on gr-s3 while its compactor is parked |
| Loki (NL, NO) | two-store cut-over: `legacy` named store = old SeaweedFS for chunks before `REDACTED_a2a6f208` (2026-09-24), `s3` = gateway from that day. `legacy` repointed at the gateway 2026-09-25 (operator: logs before 09-24 no longer queryable); never remove the first schema period |
| AWX pg_dump (NL, wave 2) | `namespaces/awx/pg-dump.tf` (canonical): gateway endpoint, creds `REDACTED_218b2888`, `awx` allow-listed |
| notrf01 etcd snapshots (HOST-level, wave 2) | `etcd-snapshot-ship.sh` on dmz03/04/05 hits the Service ClusterIP from the host: needs `REDACTED_ea08c35b = true` (Cilium `host` + `remote-node`) |
| omoikane object data (NO, wave 2, OMOIKANE-1670) | uploads, reactive-resume, auth-media, models: `S3_ENDPOINT` = gateway in the daemon repo `k8s/`, `omoikane` allow-listed. LIVE SaaS data: `BackupGatewayDown` = omoikane uploads fail |

**Enforcement:** CronJob `REDACTED_54583949` (6 h, the only namespace holding the key) lists the
project as Hetzner sees it and fails on any extra bucket or any name that is not crypt-shaped
(base32hex `[0-9a-v]{26,}`) -> `REDACTED_c95e2714` tier 1. `REDACTED_4e0a8ed8` writes
1 MiB + 64 MiB through the gateway every 6 h. `BackupGatewayDown` tier 1.

**Adding a consumer:** (1) endpoint = the gateway Service, path-style; (2) credentials =
ExternalSecret from `REDACTED_218b2888`; (3) its namespace in
`REDACTED_ff855352` (tfvars); (4) its own CiliumNetworkPolicy, if any, allows egress
to `backup-gateway:8080`; (5) **create its bucket directory first** (`rclone mkdir crypt:<name>` with
directory markers, from the runner with the crypt config): the gateway only knows a bucket once the
directory exists, and Loki/Thanos/Velero never create buckets (Loki crashed `NoSuchBucket` on
2026-09-23 until the 14 consumer directories were created); (6) NO new OpenBao path, tfvars value
or CI variable that references Hetzner.

**Traps paid for on 2026-09-23** (verbatim in root `CLAUDE-archive.md`): `runAsNonRoot` must be set in the container block; `RCLONE_AUTH_KEY` is CSV, quote the pair; crypt names are base32hex; after a remoteRef change `kubectl annotate externalsecret <n> force-sync=<epoch>`; delete `thanos.shipper.json` before restarting a sidecar; a GR apply can lose objects to `etcdserver: request timed out` (delete orphans, re-apply). History was deliberately NOT copied
(Velero partial/corrupt, Thanos 3-week hole, Loki/filer-meta age out, omoikane/litellm 14 d of
uncompressed bases); only meshsat-hub's 8.8 GiB was. **The NL and GR stores were DELETED on 2026-09-25** (operator override of the 2026-12-15 floor, Plan A on
IFRNLLEI01PRD-2887): GR Thanos/Loki moved to the gateway the same day (history dropped), Velero's read-only
`default` BSLs went with them, `seaweedfs_enabled = false` on all three sites (notrf01's local store followed the same day: its Thanos sidecars were found still shipping to no-s3, pods recreated and the 27 GB of blocks copied to Hetzner first),
the nine syno01 LUNs and the two gr-pve02 NFS export dirs are gone, the `nl-s3`/`gr-s3`/`*-seaweedfs` DNS
names deleted. Consequence: nothing written before 2026-09-23/24 exists anywhere; two `omoikane-uploads` `.webm`
were unreadable before the move (lost). Restores proven from Hetzner so far: pihole (NL, `drill-nl-pihole-hetzner-20260925d`) and Grafana on all
three sites (`drill-<site>-grafana-hetzner-20260925`: label-selected, mapped to `grafana-drill`, kopia volume
byte-complete, `grafana.db` the size of the live one); the restored PVC inherits Retain on every storage class,
so patch its PV to Delete before removing the drill namespace. Retirement recipe (paid for): StatefulSet PVCs survive a helm uninstall and the namespace controller does
not delete them, so tofu's namespace destroy times out at 5 min: patch the PVs Retain -> Delete first, delete the
PVCs by hand (CSI then removes the LUNs/zvols), re-plan; static NFS PVs need their PV objects and export dirs
removed by hand. `CnpgMetricsMissing` is gated on `REDACTED_0e952fda` (false NL/GR) and the `moved` blocks are gone (both 2026-09-25). ⚠ `kubectl get backups` resolves to CNPG's Backup here: Velero's are `backups.velero.io`.

**Namespace-mapped restore of an Argo CD app (paid for 2026-09-25, four attempts):** Argo's automated prune is
label-scoped cluster-wide, so the restored objects (still carrying `argocd.argoproj.io/instance`) AND the
Namespace are pruned within a second, and Velero then waits forever on a pod-volume restore for a pod that
is gone (delete its PodVolumeRestore to unstick it). Recipe: (a) pre-create the target namespace WITHOUT that
label (Velero copies the source namespace's labels; no modifier reaches a Namespace); (b) `resourceModifier`
ConfigMap removing the label, with an explicit `groupResource` rule per dotted kind (`deployments.apps`,
`externalsecrets.external-secrets.io`): `"*"` matches only names without a dot; (c) never set
`includeClusterResources: false`: it hides the PV, so the PVC keeps `volumeName` and stays Pending on
`already bound to a different claim`. Argo-managed namespaces on NL: bentopdf, pihole, velero, echo-server.

## Known Issues

- **notrf01 control plane, 21 October 2026 (IFRNLLEI01PRD-2950, root Known Gap 41).** A four-minute packet loss inside Terrahost between the notrf01dmz hosts broke the raft stream dmz03 (leader, member `6b47e61344c4765e`, 10.255.7.11) -> dmz05 (`a3c7b5cb20ec84a8`, 10.255.9.11): `dropped internal Raft message since sending buffer is full` 3823 times in 0.4 s, then `peer became inactive (EOF)` and `i/o timeout`; dmz05 lost the leader, its kube-apiserver died twice on `Deadline exceeded while waiting for storage readiness`; dmz02/05/06 went NotReady; every leader-election controller restarted; the CNPG primaries `meshsat-hub-main-1` and `meshsat-tak-main-1` (both on dmz05) released their lease and restarted; the Hub crash-looped on `postgres connection failed`, ingress answered 503, and the hub was down behind all three edges for six minutes while the page named txhou. **Facts that shape the next one:** the etcd peers talk over per-pair `xfrm-dmz0N` tunnels, so IPsec or provider loss between dmz03/04/05 IS raft loss (the stock `etcdHighNumberOfLeaderChanges` fired, warning, untiered); workers reach the API through `no-api-k8s` = VIP 10.255.11.5 while dmz05's kubelet is pinned to its own apiserver (`https://10.255.9.11:6443`); dmz05 runs the hub and tak Postgres primaries beside etcd and the CNPG instance manager restarts a primary that loses the API; all six hosts carry `/etc/cron.d/sync` (`12 * * * * root sync; echo 3 > /proc/sys/vm/drop_caches`, dated 16 Aug) which evicts etcd's and Postgres's page cache hourly (not the trigger that night: 22 runs, one outage); dmz05's etcd logs ten times more `apply request took too long` than dmz03 in quiet hours. **Alerts since that night:** `MeshSatBackendDown` (sms, a leg dead on EVERY edge), `MeshSatEdgeDown` gated on a live sibling, `REDACTED_d7c59693` (ntfy) + `REDACTED_6c595701` + `REDACTED_8f6d2964` in `REDACTED_77004c38-alerts.tf` (NL-only). The operator chose monitoring only; moving the primaries off the control-plane nodes, removing the cron and a Terrahost ticket were offered and declined (21 October 2026). **Triage order for any MeshSat outage:** the three edges' probes as a RANGE (`probe_success{job="meshsat-edge"} == 0`), then this cluster (`kubectl --context notrf01 get nodes`, the hub pods, `kubectl get cluster -A`, the etcd peer counters, `rate(node_netstat_Tcp_RetransSegs{cluster="notrf01"}[1m])` per node), and only then a VPS.
- **SeaweedFS on NL/GR: RETIRED 2026-09-25** (IFRNLLEI01PRD-2887, § Off-estate). The 12 SeaweedFS Known-Issues entries (filer store on CNPG, S3 ingress ModSecurity/buffering, read canary, slot exhaustion, filer.sync offsite, filer memory, low-space deadlock -2052, capacity RCA -2831, reclaim hardening -2850, object corruption -2090, PUT tail -2375, cross-site replication) are verbatim in root `CLAUDE-archive.md` § "k8s Known Issues: SeaweedFS (retired 2026-09-25)". No site runs SeaweedFS any more (notrf01 followed the same day); they matter only if a store ever comes back.
- **Velero is opt-IN since 2026-08-23** (`defaultVolumesToFsBackup: false` in `argocd-apps/velero/schedules.yaml`). Precious volumes carry `backup.velero.io/backup-volumes: <pod-spec VOLUME name>`: grafana `storage` (kps `podAnnotations`), AWX `my-awx-projects` (`web_annotations`), NL pihole `pihole-data`, and in the omoikane app repo bridge `bridge-state` ×2 + qdrant `storage`. AWX postgres has no annotation path in the operator CRD → nightly `pg_dump` CronJob to `s3://awx-pg-dumps` (`namespaces/awx/pg-dump.tf`). This removed the nightly full-cluster kopia storm (the provocation for the stall/retry chain), the notrf01 "node-agent absent on tainted CP nodes" 4-error floor, and the GR sidecar-emptyDir flap. **Roll node-agents whenever repos are wiped/re-initialized** — kopia's node-local cache vs hourly maintenance GC otherwise yields `BLOB not found` on cached content (the -2547 recurrence). `litellm` (notrf01) has NO coverage by any mechanism (no barman, no schedule, not annotated) — a deliberate operator ruling, not an oversight; do not read the quiet alert as coverage.
- **grafana `initChownData` is disabled** (kps values): its `chown -R` runs as root with capabilities `[drop ALL, add CHOWN]` — no DAC_OVERRIDE — and cannot traverse grafana's own 0700 `png/csv/pdf` dirs on a lived-in volume; it crash-loops, helm `atomic` rolls back, and three notrf01 applies failed on it before the exact-spec reproduction found it. `fsGroup: 472` owns the volume anyway.
- **2026-08-24/25 addendum (IFRNLLEI01PRD-2605 continuation).** The estate-wide ext4 `emergency_ro` storm was **nl-nas01 memory starvation** (a 16GB nested-PVE VMM guest left DSM+iSCSI ~3GB; stalls past initiator timeouts → aborts → RO latches). Fixed by evacuating that VM's 7 LXC into the PVE cluster and shutting it down. **RO-latch cure runbook: cordon → delete pod → ≥6 min podless (kubelet must unstage the globalmount) → uncordon; a fast same-node bounce reuses the stale mount and does NOT clear the latch. After any RO storm, sweep EVERY PVC pod — CrashLoopBackOff pods pass a phase==Running filter but fail exec probes; treat un-probe-able pods as suspect.** Related wedge cures, all seen twice+: seaweedfs master raft goes leaderless on peer churn (bounce all three masters; alert `SeaweedFSMasterRaftLeaderless` now watches it); velero server/node-agent controllers go silent after S3 flaps (bounce them; `REDACTED_45e7a03a` watches); a CNPG cluster's failed Backup CR blocks its per-cluster backup queue (delete the failed CR). NL-only: `syno-nas-health` rules (swap-pressure + load — UCD memAvailReal is free-only and must never be thresholded) via the `snmp-syno` scrape lane.
- **kubeadm upgrade runbook (established 2026-08-16, first-ever minor upgrades, IFRNLLEI01PRD-2373):** one minor at a time; per cluster: fresh per-CP etcd snapshots (`etcdctl snapshot save` inside the etcd pod; verify with `etcdutl snapshot status` — etcd 3.6 moved `status` out of etcdctl), first-CP `kubeadm upgrade apply vX.Y.Z -y` on a healthy NON-leader (NL: ctrl03), others `kubeadm upgrade node`, workers last, drain each node for its kubelet bump. **Hard rules learned:** (1) `kubeadm upgrade node/apply` MUST succeed (RC=0) BEFORE touching kubelet — kubelet minors remove flags (1.35 removed `--pod-infra-container-image`) and only a successful kubeadm run regenerates `/var/lib/kubelet/kubeadm-flags.env`; a new kubelet against the old flags file crash-loops, and a crash-looping kubelet then deadlocks the retried upgrade (it can't roll static pods). (2) ctrl02 (LXC) always needs `--ignore-preflight-errors=SystemVerification`. (3) Pre-delete PDB-pinned single-replica pods (argocd trio+server, my-awx-*, metrics-server, prometheus-operator, kube-state-metrics, seaweedfs filer/master/volume) before drains. (4) A transient `Forbidden (User "kubernetes-admin")` can appear right after a CP's apiserver restarts (authorizer warmup) — retry, don't diagnose.
- **Alert hygiene 2026-09-25** (all sites): `REDACTED_8cdf02da` ignores the post-restart zero gauge and gives weekly schedules 8 d; the logging CiliumNetworkPolicy admits Prometheus on 3500 (loki-canary TargetDown since 09-10); `REDACTED_50695a0e` ignores the event-driven `omoikane_unit_failures.prom`; the CNPG rules scope by `{site=""}` (their `cluster` label is the CNPG cluster name: two rules had never fired, one fired forever). The 19 frozen textfile producers on nlclaude01 are in `textfile_collector/stale-20260925/`; only the two P0-2 dead-man files stay.
- **kube-proxy on nlk8s-ctrl02 (LXC)**: crash-looped 8,960 times (22-25 Sep) on `open /proc/sys/net/netfilter/nf_conntrack_max: permission denied` (an LXC cannot write host sysctls). Fixed 2026-09-25 by `conntrack.maxPerCore: 0` + `min: 0` in the kubeadm-owned `kube-system/kube-proxy` ConfigMap (kube-proxy then leaves conntrack alone; Cilium runs REDACTED_fd61d0fe anyway). NOT in tofu: kubeadm regenerates that ConfigMap on `kubeadm upgrade`, re-apply it then. The kube-proxy DaemonSet itself is still "under review".
- **kube-apiserver on nlk8s-ctrl01**: chronic apiserver crash-loop (~1994 restarts as of 2026-07-24). **Root cause is etcd WAL fsync latency on the hypervisor's ZFS rpool — NOT the old pve01 memory-pressure / androidsdk01 story (obsolete).** ctrl01 was migrated off nl-pve01 (~2026-05) and now runs as **QEMU VM 101850601 on nlpve04** — a 4th NL hypervisor (EPYC 9334, 32c/64t, ~135 GB) absent from most docs and from the `pve/` repo; its rpool is a consumer-NVMe mirror with **no SLOG** (`zpool iostat -l` write syncq_wait ~1s). Slow etcd (WAL fdatasync 1–2 s, apply/range up to ~2 s) → apiserver `/livez` HTTP 500 → kubelet restarts it (now a graceful exit 0, not the old exit 137/OOM). Worsens during long `vzdump` backups on pve04. Tracked in **IFRNLLEI01PRD-1741** (+ **1861** etcdInsufficientMembers); a 200 MiB/s backup `bwlimit` (2026-07-09) helped but does not cover off-schedule rpool I/O (a Friday 2026-07-24 flap confirmed this). Durable fix: live-migrate ctrl01 off pve04's rpool, or add a PLP/Optane SLOG vdev. See memory `reference_etcd_tuning` + `reference_k8s_api_lb`.
- **K8s API endpoint / control-plane LB**: `api-k8s.example.net:6443` (kubeadm `controlPlaneEndpoint`, Cilium `k8sServiceHost`, and the Gatus `K8s-NL-API-down` Twilio SMS check) → VIP **10.0.X.X**, served by a keepalived + dockerized-haproxy LXC pair — **nlk8s-haproxy01** (LXC 101850401, pve01, .85.6, keepalived MASTER, normally holds the VIP) + **nlk8s-haproxy02** (LXC 103850401, pve03, .85.7, BACKUP). haproxy runs as a Docker container (`haproxytech/haproxy-alpine:latest`, cfg `/srv/haproxy/config/haproxy.cfg`, single-process → reload = `docker restart haproxy`; watchtower auto-updates the `:latest` image). **Not in any git repo/pipeline** (only the LXC `.conf` is in `pve/`) — live-is-source-of-truth. **2026-07-24:** replaced the backend's bare TCP-connect check with an HTTPS health check (`option httpchk` / `http-check send meth GET uri /readyz` / `http-check expect status 200` + `check check-ssl verify none`) so a listening-but-unhealthy apiserver (the ctrl01 flap above) is evicted from rotation instead of round-robining ~1/3 of Gatus probes onto it and paging. Also fronts OpenBao (:8200); stats on :8404. See memory `reference_k8s_api_lb`.
- **Velero backup wipe = TWO-part operation (2026-08-06, learned the hard way)** — after the nl-pve03 outage, all Velero backups were deliberately wiped (operator-approved) to clear SeaweedFS capacity exhaustion (95% → 34%).
  - **What actually freed the space was deleting the Velero CRs, not the bucket**: `kubectl delete deletebackuprequests -n velero --all` then `kubectl delete backups -n velero --all` — 3 STALLED DeleteBackupRequests were jamming the deletion queue; by the time `fs.rm /buckets/velero` ran there was nothing left to remove.
  - **Wiping the bucket alone breaks every per-namespace kopia repo**: the `BackupRepository` CRs still point at repo structures that no longer exist, and the next backup fails with N× `repository not initialized in the provided storage` (observed: `PartiallyFailed`, 60 errors on a fresh run). **Fix: `kubectl delete backuprepositories -n velero --all`** — Velero recreates and initializes them unaided (observed: 7 CRs back, all `Ready`, error count 0). Rule: **object storage AND the BackupRepository CRs, always both.**
  - Aborted-run debris persists: `Failed` PodVolumeBackup objects keep the aborted run's name prefix (`post-wipe-verify-*`) — **check object name prefixes before calling a failure current**; they read like a live regression in any status sweep.
  - First backup against a freshly wiped repo is **very slow** (nothing dedupes) and its full-cluster I/O caused a transient LibreNMS SNMP-unreachable burst across ~11 hosts (17:38 UTC) — expect noise, don't triage it as host failures.
  - **Pod-reseat pattern (same day):** after a multi-node outage k8s never rebalances — `seaweedfs-master-1` sat Pending 3h27m on worker-memory (not disk). To reseat a small Pending pod, find a stateless multi-replica pod on the blocked node (`--field-selector spec.nodeName=<node>`, sum memory requests) and delete one replica; the scheduler redistributes it (~20 s to scheduled).
- **cilium-operator**: 90+ restarts accumulated — not a recent regression
- **ArgoCD server.secretkey**: Runtime patch applied (2026-03-15). velero.io resource exclusions added via MR !230 to fix Velero OutOfSync.
- **Kubernetes MCP `node_management` drain is broken on kubectl 1.36 (found 2026-09-13).** It passes `--delete-local-data`, which kubectl removed, so every drain (even `dryRun`) fails with `unknown flag`. Drain with `kubectl_generic` instead: `command: drain`, `name: <node>`, flags `ignore-daemonsets: true`, `delete-emptydir-data: true`, `timeout: 600s` (used for node04's 12 -> 10 GiB resize; long-graceful pods such as prometheus push the call into the background, wait for its completion). `cordon` / `uncordon` via `node_management` still work.
- **NL velero kopia-maintain job loops are still live (rechecked 2026-09-13, IFRNLLEI01PRD-2793).** `awx-`, `monitoring-` and `pihole-default-kopia-maintain-job-*` pods end in `Error` about every 5 min on whichever worker they land; they did not stop after the 08-26 maxVolumes fix. The `monitoring` repo has a corrupt index blob (IFRNLLEI01PRD-2396). Do not read a pile of `Error` pods on one worker as that worker's fault.

## Things to Never Do

- Do not run `tofu apply` locally — always use Atlantis via MR
- Do not `kubectl apply` resources managed by OpenTofu — Atlantis will detect drift and revert
- Do not change Pod CIDR (10.0.0.0/16) — it must not overlap with GR cluster (10.1.0.0/16)
- Do not remove ExternalSecret `deletionPolicy: Retain` — secrets must survive ESO restarts
- Do not set Tetragon policies to enforce mode without explicit instruction — observe-only is intentional
- Do not switch ModSecurity from DetectionOnly to On without explicit instruction
