#!/usr/bin/env bash
# pve_hosts.sh — the ONE host list for pve_detect_drift.sh and pve_sync_drift.sh.
# Sourced, never executed.
#
# Until 1 December 2026 both scripts carried their own copy of
# "nl-pve01 nl-pve02 nl-pve03" (IFRNLLEI01PRD-3018 follow-up):
#   - nlpve04, the densest node of the estate, was never checked or synced;
#   - the two powered-off nodes counted as ERROR on every run, so
#     detect_pve_qemu_drift exited 2 every 30 minutes and a real drift (exit 1)
#     or a real unreachable host could not be told apart from the standing red.

# Every NL PVE node whose guest configs live under pve/<host>/ in this repo.
PVE_HOSTS="nl-pve01 nl-pve02 nl-pve03 nlpve04"

# Nodes that are DELIBERATELY powered off. Unreachable + listed here = reported
# as [OFFLINE] and skipped, not an error; their Git configs are left untouched.
# Unreachable and NOT listed = ERROR (exit 2), as before: an unreachable host
# must never read as "in sync".
# Reachable while listed = a [STALE-LIST] warning on every run: remove the entry.
#   nl-pve01  off since 4 October 2026, hardware replaced, rejoins (IFRNLLEI01PRD-2864)
#   nl-pve02  off since 25 August 2026, pending decommission (IFRNLLEI01PRD-2818)
PVE_HOSTS_EXPECTED_OFFLINE="nl-pve01 nl-pve02"

pve_host_expected_offline() {
  case " ${PVE_HOSTS_EXPECTED_OFFLINE} " in *" $1 "*) return 0 ;; esac
  return 1
}
