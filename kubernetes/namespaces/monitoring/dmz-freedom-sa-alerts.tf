# =============================================================================
# DMZ Freedom-SA health + mesh iBGP/BFD alert rules  (IFRNLLEI01PRD-1643)
#
# Closes the monitoring gap from the 2026-07-06 incident: a half-dead
# nl-freedom IPsec SA on a notrf01dmz0X host (IKE ESTABLISHED + xfrm iface UP
# but ESP data-plane dead) black-holed the iBGP path to the NL route
# reflectors for ~4h with NO alert. Two metric sources are now watched:
#
#  1) freedom-sa-watchdog.sh (cron */1 on notrf01dmz01..04, scraped via the
#     node_exporter textfile collector under Prometheus job "omoikane-node").
#     It probes the Freedom tunnel data-plane and auto-rekeys a stale SA
#     (automating the proven `swanctl --terminate --ike nl-freedom` recovery).
#     Script + design: infrastructure edge/dmz/_tools/freedom-sa-watchdog.sh.
#
#  2) frr_exporter (:9342) on the route reflectors + VPS edge nodes
#     (jobs "frr-route-reflectors" / "frr-edge-nodes" in main.tf) — the
#     general per-peer iBGP + BFD session state, previously scraped but
#     UN-alerted (only Gatus aggregate counts consumed it).
#
#  3) mesh-sa-heal.sh (edge-mesh-sa-heal.timer, every minute on notrf01dmz01..06,
#     same textfile collector): re-initiates a strongSwan leg that has no SA
#     left (IFRNLLEI01PRD-3044). Source: infrastructure edge/_tools/mesh-sa-heal.sh.
#
# The 10.0.X.X / 10.0.X.X BFD peers are the NL/GR ASAs, which cannot
# run BFD (ASA 9.16) — their frr_bfd_peer_state is permanently 0 and is
# excluded from MeshBFDSessionDown so it is not a chronic false positive.
#
# Memory: claude-gateway memory/dmz02_bgp_audit_nexthopself_redherring_20260708.md
# =============================================================================

resource "kubernetes_manifest" "dmz_freedom_sa_alert_rules" {
  manifest = {
    apiVersion = "monitoring.coreos.com/v1"
    kind       = "PrometheusRule"
    metadata = {
      name      = "dmz-freedom-sa-alert-rules"
      namespace = "monitoring"
      labels = {
        "app.kubernetes.io/part-of" = "kube-prometheus"
        "prometheus"                = "monitoring"
        "role"                      = "alert-rules"
        "release"                   = "monitoring"
      }
    }
    spec = {
      groups = [
        {
          name     = "dmz-freedom-sa-health"
          interval = "1m"
          rules = [
            {
              # The watchdog cannot reach the Freedom tunnel far-end OR RR1
              # over xfrm-nl-freedom -> ESP data-plane black-holed. The
              # watchdog is force-rekeying it; alert so a human is aware.
              alert = "DMZFreedomSABlackhole"
              expr  = "freedom_sa_watchdog_freedom_reachable == 0"
              for   = "3m"
              labels = {
                severity = "warning"
                category = "mesh-ipsec"
              }
              annotations = {
                summary     = "notrf01dmz Freedom data-plane black-holed ({{ $labels.instance }})"
                description = "freedom-sa-watchdog on {{ $labels.instance }} has been unable to reach the nl-freedom tunnel far-end or RR1 over xfrm-nl-freedom for 3+ min = a half-dead/black-holed ESP SA (the IFRNLLEI01PRD-1643 failure class). If the watchdog is armed it is force-rekeying (`swanctl --terminate --ike nl-freedom`); a matching DMZFreedomSAAutoRekeyed should follow. If this persists >10 min the auto-rekey is NOT clearing it — check the nl-freedom SA and the Freedom WAN. Runbook: claude-gateway memory/dmz02_bgp_audit_nexthopself_redherring_20260708.md."
              }
            },
            {
              # The watchdog fired a forced re-key in the last 15 min = a real
              # half-dead SA was auto-recovered. Recurrence => upstream Freedom
              # instability worth chasing at the ISP/underlay.
              alert = "DMZFreedomSAAutoRekeyed"
              expr  = "increase(freedom_sa_watchdog_terminate_total[15m]) > 0"
              for   = "0m"
              labels = {
                severity = "warning"
                category = "mesh-ipsec"
              }
              annotations = {
                summary     = "Freedom-SA watchdog auto-rekeyed a stale SA on {{ $labels.instance }}"
                description = "The IFRNLLEI01PRD-1643 auto-recovery fired: freedom-sa-watchdog force-terminated a half-dead nl-freedom IKE SA on {{ $labels.instance }} in the last 15 min so strongSwan re-established a fresh SA. The incident self-healed, but investigate WHY the SA went stale — repeated firings mean the Freedom underlay/ISP is flapping and the tunnel keeps half-dying."
              }
            },
            {
              # Dead-man for the watchdog cron itself (who-watches-the-watchdog).
              alert = "DMZFreedomSAWatchdogStale"
              expr  = "time() - freedom_sa_watchdog_last_run_timestamp > 900"
              for   = "5m"
              labels = {
                severity = "warning"
                category = "mesh-ipsec"
              }
              annotations = {
                summary     = "Freedom-SA watchdog stopped running on {{ $labels.instance }}"
                description = "freedom_sa_watchdog_last_run_timestamp on {{ $labels.instance }} is >15 min old — the */1 cron has stopped, so the -1643 auto-recovery + black-hole detection is dark on this host. Check the root crontab and /usr/local/sbin/freedom-sa-watchdog.sh on the host."
              }
            },
            {
              # nl-freedom IKE itself is DOWN (not half-dead) — a genuine
              # Freedom outage. The watchdog deliberately does NOT rekey a
              # down SA (charon/DPD re-establishes); budget failover should
              # be carrying traffic. Informational so it isn't confused with
              # the half-dead case.
              alert = "DMZFreedomIKEDown"
              expr  = "freedom_sa_watchdog_ike_established == 0"
              for   = "5m"
              labels = {
                severity = "warning"
                category = "mesh-ipsec"
              }
              annotations = {
                summary     = "nl-freedom IKE SA down on {{ $labels.instance }}"
                description = "The nl-freedom IKE SA on {{ $labels.instance }} is not ESTABLISHED for 5+ min — a real Freedom-path outage (distinct from the half-dead case; the watchdog will not force-rekey a down SA). Verify the Freedom WAN and that the budget path (via nlrtr01) is carrying the omoikane traffic."
              }
            },
          ]
        },
        {
          # mesh-sa-heal.sh (IFRNLLEI01PRD-3044, 11 December 2026): every minute on
          # notrf01dmz01..06 it initiates the child of a strongSwan-to-strongSwan
          # conn that has had no INSTALLED child SA for two runs. Built after
          # Terrahost dropped 185.125.169.0/24 for four minutes: dmz05<->dmz02 and
          # dmz05<->dmz03 were abandoned by both ends, dmz05 stayed Ready while cut
          # from two cluster peers, and auth.meshsat.net was down on both EU edges
          # until the legs were initiated by hand (TGOPS-3786).
          # job omoikane-node (dmz hosts) or node-exporter-edge (the three VPS): the same textfile is also scraped by the notrf01
          # cluster's own node-exporter job; one series per host is enough.
          name     = "mesh-sa-heal"
          interval = "1m"
          rules = [
            {
              # Four runs without a child SA = the healer has initiated at least
              # once and the leg is still down: the peer is unreachable, or the
              # healer is disarmed, or charon refuses. This is the state that
              # took auth.meshsat.net down, so it pages (owner, 11 December 2026).
              #
              # count(): ONE series however many legs are down. A provider loss
              # takes a dozen legs on several hosts at the same minute; one fault
              # must be one alert, not a dozen. Which legs: the query in the
              # description.
              alert = "MeshLegNoSA"
              expr  = "count(mesh_sa_heal_consecutive_missing{job=~\"omoikane-node|node-exporter-edge\"} >= 4) > 0"
              for   = "1m"
              labels = {
                severity = "critical"
                category = "mesh-ipsec"
                tier     = "1" # ntfy page, no SMS (owner decision 2026-12-11, IFRNLLEI01PRD-3044)
              }
              annotations = {
                summary     = "{{ $value }} mesh IPsec leg(s) have no SA and the healer has not restored them"
                description = "mesh-sa-heal has seen no INSTALLED child SA on {{ $value }} strongSwan leg(s) of notrf01dmz01-06 or the three edge VPS in four or more consecutive one-minute runs, so it has initiated at least once and the leg is still down. Which: `mesh_sa_heal_consecutive_missing{job=~\"omoikane-node|node-exporter-edge\"} >= 4` (labels instance, conn). A `k8s-dmz0N` or `pair` leg is a notrf01 cluster link (etcd peers, CoreDNS, Postgres replication ride it) and a node cut from some peers still reports Ready: on 11 December 2026 two such legs took auth.meshsat.net down. On the host: `journalctl -t mesh-sa-heal --since -15min`, `swanctl --list-sas`, ping the peer's public address; by hand `swanctl --initiate --child <conn>` (never `--ike`). Many legs on hosts of one subnet = the provider's network, and they return when it does. Runbook: edge/docs/bgp-ipsec.md, Silent legs."
              }
            },
            {
              # The healer brought a leg back in the last 15 min. Not a fault by
              # itself; recurrence is the provider's network between the notrf01
              # subnets (21 October and 11 December 2026).
              alert = "MeshSAHealerInitiated"
              expr  = "increase(mesh_sa_heal_initiate_total{job=~\"omoikane-node|node-exporter-edge\"}[15m]) > 0"
              for   = "0m"
              labels = {
                severity = "warning"
                category = "mesh-ipsec"
              }
              annotations = {
                summary     = "mesh-sa-heal re-initiated an abandoned IPsec leg on {{ $labels.instance }}"
                description = "mesh-sa-heal on {{ $labels.instance }} ran `swanctl --initiate --child` in the last 15 min for a leg that both ends had given up. Which leg and whether it came back: `journalctl -t mesh-sa-heal --since -30min` on the host. Several hosts at once = a network loss at the provider; look at what happened in the cluster during it (node NotReady events, CNPG failovers)."
              }
            },
            {
              # Dead-man: the timer stopped, or charon does not answer swanctl.
              alert = "MeshSAHealerStale"
              expr  = "(time() - mesh_sa_heal_last_run_timestamp{job=~\"omoikane-node|node-exporter-edge\"} > 600) or (mesh_sa_heal_charon_up{job=~\"omoikane-node|node-exporter-edge\"} == 0)"
              for   = "5m"
              labels = {
                severity = "warning"
                category = "mesh-ipsec"
              }
              annotations = {
                summary     = "mesh-sa-heal is not running, or charon is not answering, on {{ $labels.instance }}"
                description = "Either mesh_sa_heal_last_run_timestamp on {{ $labels.instance }} is over 10 min old (`systemctl status edge-mesh-sa-heal.timer edge-mesh-sa-heal.service`) or the healer got nothing from `swanctl --list-conns` (`systemctl status strongswan`). Until fixed, an abandoned leg on this host stays down until somebody initiates it by hand."
              }
            },
            {
              # The kill switch /etc/mesh-sa-heal.disabled was left in place.
              alert = "MeshSAHealerDisarmed"
              expr  = "mesh_sa_heal_dryrun{job=~\"omoikane-node|node-exporter-edge\"} == 1"
              for   = "6h"
              labels = {
                severity = "warning"
                category = "mesh-ipsec"
              }
              annotations = {
                summary     = "mesh-sa-heal has been in observe-only mode for 6 h on {{ $labels.instance }}"
                description = "/etc/mesh-sa-heal.disabled exists on {{ $labels.instance }} (or DRYRUN=1 is set in the unit): the healer counts missing legs and initiates nothing. Remove the file when the maintenance that needed it is over."
              }
            },
          ]
        },
        {
          name     = "mesh-ibgp-bfd"
          interval = "1m"
          rules = [
            {
              # A route-reflector, VPS-edge, or omoikane app-DMZ iBGP session
              # left Established. The DMZ pair only became reachable by this rule
              # in OMOIKANE-1437: they were in no frr scrape job, so despite both
              # running bgpd and serving :9342, this alert produced no series for
              # them and could not fire. Expr is deliberately job-agnostic — the
              # coverage lives in the scrape config, not here.
              alert = "MeshiBGPPeerDown"
              expr  = "frr_bgp_peer_state != 1"
              for   = "10m"
              labels = {
                severity = "warning"
                category = "mesh-bgp"
              }
              annotations = {
                summary     = "iBGP peer {{ $labels.peer }} down on {{ $labels.instance }}"
                description = "frr_bgp_peer_state for peer {{ $labels.peer }} (AS {{ $labels.peer_as }}) on {{ $labels.instance }} has not been Established for 10+ min. This is the AS65000 tunnel mesh (route reflectors + VPS edge). Check the tunnel/IPsec SA carrying that session."
              }
            },
            {
              # A BFD session that should be up went down = sub-second
              # data-plane liveness failure. Excludes the NL/GR ASAs
              # (10.0.X.X / 10.0.X.X) which cannot run BFD.
              alert = "MeshBFDSessionDown"
              expr  = "frr_bfd_peer_state{peer!~\"10.0.X.X|10.0.X.X\"} == 0"
              for   = "5m"
              labels = {
                severity = "warning"
                category = "mesh-bfd"
              }
              annotations = {
                summary     = "BFD session down: {{ $labels.local }} <-> {{ $labels.peer }}"
                description = "A BFD-monitored iBGP session ({{ $labels.local }} <-> {{ $labels.peer }}) has BFD down for 5+ min. BFD exercises the ESP data-plane, so a down BFD session that used to be up signals a black-holed tunnel even while the interface stays up. (ASA peers are excluded — ASA 9.16 has no BFD.)"
              }
            },
          ]
        },
      ]
    }
  }
}
