# =============================================================================
# Estate-Scope Prometheus Alert Rules — NL ONLY (mirror-exempt)
#
# These rules watch things that exist ONCE in the estate and are scraped only
# by the NL Prometheus: the Pacemaker cluster (HAHA / IoT hosts) and the
# omoikane edge/DMZ hosts (ClamAV gate, restic retention + mirror, systemd
# timer units). They were split out of custom-alerts.tf on 2026-08-16 for the
# NL<->GR mirror campaign so custom-alerts.tf can be byte-identical in both
# repos. This file is on the mirror-exemption list — do NOT copy it to the GR
# repo; GR's Prometheus never sees these series and every rule would sit in
# permanent `absent()`-style limbo or simply never evaluate.
#
# Rule bodies are moved VERBATIM from custom-alerts.tf (same alert names,
# exprs, labels, annotations, and group names) — only the PrometheusRule
# OBJECT holding them changed, which changes Prometheus rule-group file
# membership but not alert identity.
#
# Deleted during the same split (NOT moved here): the 3 legacy counter-based
# Velero rules from the custom-backup group — VeleroBackupPartiallyFailed,
# VeleroBackupFailed, VeleroBackupStale. Documented-broken: `increase(...)`
# on velero_* counters resets on every velero pod restart (a week holding
# ~35 PartiallyFailed backups measured 0), and velero_backup_last_status
# reports PartiallyFailed as success=1. Superseded by the 6 gauge-based rules
# in velero-backup-alerts.tf (MR !440/!441), which both sites now run.
# =============================================================================

resource "kubernetes_manifest" "estate_alert_rules" {
  manifest = {
    apiVersion = "monitoring.coreos.com/v1"
    kind       = "PrometheusRule"
    metadata = {
      name      = "estate-alert-rules"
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
          # Frigate NVR recording health (nlfrigate01). 27 September to
          # 3 October 2026 dockerd started frigate before /volume1/frigate was
          # mounted; the container bind-mounted the empty rootfs dir and
          # recorded onto the 30 G LXC rootfs, pruned to minutes, for 6 days,
          # container healthy throughout. Two independent signals: the
          # container's own fs type, and segment freshness ON THE NAS.
          # Producer + runbook: docker/nlfrigate01/frigate/CLAUDE.md.
          name = "custom-frigate"
          rules = [
            {
              alert = "FrigateRecordingNotOnNFS"
              expr  = "frigate_recordings_storage_is_nfs == 0"
              for   = "5m"
              labels = {
                severity = "critical"
              }
              annotations = {
                summary     = "Frigate is recording onto the LXC rootfs, not the NAS"
                description = "/media/frigate inside the frigate container on {{ $labels.instance }} is not NFS: footage goes to the 30 G LXC rootfs and Frigate prunes it to minutes. Usual cause: the container started before /volume1/frigate was mounted. Fix: confirm 'mountpoint /volume1/frigate' in the LXC, then 'docker compose -f /srv/frigate/docker-compose.yml restart'; recover the hidden underlay per docker/nlfrigate01/frigate/CLAUDE.md."
              }
            },
            {
              alert = "FrigateNotRecording"
              expr  = "min by (instance) (frigate_recordings_newest_segment_age_seconds) > 900"
              for   = "5m"
              labels = {
                severity = "critical"
              }
              annotations = {
                summary     = "No Frigate camera has written a segment to the NAS in 15 min"
                description = "The newest recording segment on the NAS across ALL cameras is {{ $value | humanizeDuration }} old on {{ $labels.instance }}. Frigate is down, recording elsewhere (see FrigateRecordingNotOnNFS), or the NFS mount is hung (frigate_recordings_nas_probe_ok)."
              }
            },
            {
              alert = "FrigateCameraNotRecording"
              expr  = "frigate_recordings_newest_segment_age_seconds > 3600"
              for   = "30m"
              labels = {
                severity = "warning"
              }
              annotations = {
                summary     = "Frigate camera {{ $labels.camera }} has written no segment in over 1h"
                description = "Camera {{ $labels.camera }} has no recording segment on the NAS for {{ $value | humanizeDuration }} while others may still record. GR cameras (05-08) cross the NL-GR IPsec mesh: check the tunnel and the camera's ffmpeg in 'docker logs frigate'."
              }
            },
            {
              alert = "FrigateRecordingExporterStale"
              expr  = "up{job=\"frigate-recording\"} == 0 or (time() - node_textfile_mtime_seconds{job=\"frigate-recording\"}) > 300"
              for   = "10m"
              labels = {
                severity = "warning"
              }
              annotations = {
                summary     = "Frigate recording-health metrics on {{ $labels.instance }} are not fresh"
                description = "node_exporter on nlfrigate01 is unreachable or frigate_recording.prom has not been rewritten in over 5 min, so the Frigate recording alerts are blind. Check 'systemctl status frigate-recording-exporter.timer prometheus-node-exporter' in the LXC."
              }
            }
          ]
        },
        {
          # Pacemaker cluster (HAHA / IoT) — catches forgotten "crm node standby"
          # state. Today's incident: weekly-update playbook left iot02 in standby
          # for ~16h with zero alerting, so the cluster lost failover redundancy
          # silently. Metric source: native/haha/pacemaker-standby-exporter/
          # (textfile collector on iot01/iot02/iotarb01).
          name = "custom-pacemaker"
          rules = [
            {
              alert = "PacemakerNodeStuckStandby"
              expr  = "max by (node) (pacemaker_node_standby) == 1"
              for   = "30m"
              labels = {
                severity = "warning"
              }
              annotations = {
                summary     = "Pacemaker node {{ $labels.node }} stuck in standby for >30m"
                description = "Pacemaker node {{ $labels.node }} has been in standby (no resources allowed) for more than 30 minutes — cluster has lost failover redundancy. Likely cause: a maintenance / weekly-update playbook left the node in standby and forgot to bring it back online. Recover with 'crm node online {{ $labels.node }}' from any cluster member."
              }
            },
            {
              alert = "PacemakerStandbyExporterStale"
              expr  = "(time() - max by (instance) (node_textfile_mtime_seconds{file=~\".*pacemaker_standby.prom\"})) > 600"
              for   = "5m"
              labels = {
                severity = "warning"
              }
              annotations = {
                summary     = "pacemaker-standby-exporter on {{ $labels.instance }} has not refreshed in >10m"
                description = "The pacemaker-standby-exporter.timer on {{ $labels.instance }} has not updated /var/lib/node_exporter/textfile_collector/pacemaker_standby.prom in over 10 minutes. PacemakerNodeStuckStandby may be evaluating stale data. Check 'systemctl status pacemaker-standby-exporter.timer'."
              }
            }
          ]
        },
        {
          # Home Assistant recorder (IFRNLLEI01PRD-2402). 30 Sep - 4 Oct 2026 the
          # recorder wedged (StaleDataError on every commit) and wrote nothing for
          # 4 days while HA, Gatus and Pacemaker all read green. The metric is the
          # newest mtime of home-assistant_v2.db / -wal, emitted every 60s only by
          # the node holding /mnt/iot (native/haha/ha-recorder-exporter/). Because
          # the value IS a timestamp, a dead exporter on the active node ages it
          # and fires the Stale rule too; Absent covers "no node emits at all".
          # Healthy write cadence is seconds, so 15 min of silence is never normal.
          name = "custom-homeassistant"
          rules = [
            {
              alert = "HomeAssistantRecorderStale"
              expr  = "(time() - max(ha_recorder_db_last_write_timestamp_seconds)) > 900"
              for   = "5m"
              labels = {
                severity = "warning"
              }
              annotations = {
                summary     = "Home Assistant recorder has not written to its DB in >15m"
                description = "Home Assistant has stored no new state in its recorder for {{ $value | humanizeDuration }}. Since 11 December 2026 the recorder is MariaDB schema homeassistant on the Galera cluster via ProxySQL, no longer home-assistant_v2.db; the exporter reads MAX(states.last_updated_ts) and leaves the old value to age when the query fails. HA may still serve normally while recording no history. Check docker logs homeassistant | grep -i recorder on the active node, then Galera and ProxySQL (native/dbcluster/CLAUDE.md). A recorder that could not reach the database at HA start gives up after 10 tries and stays off until an HA core restart under crm resource maintenance g_iot_stack on (native/haha/CLAUDE.md, Restarting Home Assistant safely). Also fires if HA itself is down."
              }
            },
            {
              alert = "HomeAssistantRecorderMetricAbsent"
              expr  = "absent(ha_recorder_db_last_write_timestamp_seconds)"
              for   = "15m"
              labels = {
                severity = "warning"
              }
              annotations = {
                summary     = "No IoT node reports the Home Assistant recorder last-write time"
                description = "ha_recorder_db_last_write_timestamp_seconds is missing, so HomeAssistantRecorderStale is blind. Either /mnt/iot is mounted nowhere (g_iot_stack down) or the active node lacks ha-recorder-exporter.timer: install it from native/haha/ha-recorder-exporter/ (it was installed on iot02 only on 2026-10-04, iot01 was offline)."
              }
            }
          ]
        },
        {
          # OMOIKANE-1485 follow-up, 2026-08-23.
          #
          # Generalises PacemakerStandbyExporterStale above, which guards ONE
          # file. A textfile-collector gauge has no staleness of its own:
          # node_exporter re-serves a .prom file forever, so Prometheus keeps
          # reporting a month-old value with a fresh timestamp. That is worse
          # than a missing metric — a missing metric reads as absent, a frozen
          # one reads as healthy.
          #
          # Found the hard way: scripts/yt-untriaged-report.sh (written
          # 2026-07-26 precisely so the 831-issue YouTrack backlog could not
          # regrow) was never scheduled. It ran once, and for 28 days
          # Prometheus served omoikane_yt_open=433 / omoikane_yt_untriaged=429
          # while the truth was 85 / 14 — a 31x error on a gauge whose entire
          # job was to be believed. The producer is now on cron; this rule is
          # the guard that would have caught it without anyone looking.
          #
          # node_textfile_mtime_seconds is exported per file by node_exporter
          # itself, so the freshness signal already existed and was already
          # scraped — nothing consumed it. Verified present on all five estate
          # jobs (chatops-node, omoikane-node, node-exporter,
          # node-exporter-edge, node-exporter-iot-cluster) before this rule was
          # written; do not author a selector against an unverified label.
          #
          # 7d is deliberately generous: it must not fire on legitimately slow
          # producers (weekly rebuilds). EXPECT 8 immediate firings on first
          # apply (measured against live Prometheus, not estimated; omoikane_yt
          # would have been the 9th until its producer was put on cron today) —
          # plan_adherence_gate (44d), infra (42d),
          # renovate_autonomy_audit (41d), chaos_findings_autoverify (37d),
          # freedom_ont (37d), renovate_autonomy_metrics (37d),
          # prompt_refinement + eval_flywheel (22d). Those are real: each is a
          # producer that stopped and left its last numbers on display. Retire
          # the file or restore the producer; do not raise the threshold.
          # pacemaker_standby.prom is excluded — the 10-minute rule above owns
          # it and would double-fire.
          name = "custom-textfile-freshness"
          rules = [
            {
              alert = "NodeTextfileExporterStale"
              expr  = "(time() - node_textfile_mtime_seconds{file!~\".*(pacemaker_standby|omoikane_unit_failures).prom\"}) > 604800" # omoikane_unit_failures.prom is EVENT-driven (written by omoikane-alert.sh on a unit failure): a host with no failures for a week is healthy, not stale
              for   = "1h"
              labels = {
                severity = "warning"
              }
              annotations = {
                summary     = "textfile exporter {{ $labels.file }} on {{ $labels.instance }} is >7d stale"
                description = "{{ $labels.file }} on {{ $labels.instance }} has not been rewritten in over 7 days, but node_exporter still exports its contents, so every gauge in it is being served to Prometheus as if current. Any dashboard or rule reading those series is reading frozen numbers. Fix the producer (cron/systemd timer that writes the file) or delete the file — absent data is honest, stale data is not."
              }
            }
          ]
        },
        {
          # OMOIKANE-1527 / OMOIKANE-1520.
          #
          # Velero ran for 244 days and never once produced a Completed backup.
          # Nothing alerted because nothing COULD: velero exports 27 metric
          # series on :8085 but had no Service and no ServiceMonitor, so every
          # velero_* query returned 0 series. The metrics were wired up first
          # (argocd-apps/velero/servicemonitor.yaml); these expressions are
          # written against series confirmed present in Prometheus rather than
          # assumed metric names.
          name = "custom-omoikane-malware-gate"
          rules = [
            {
              # OMOIKANE-1434. The daemon's malware gate defaults to BLOCK mode:
              # an upload it cannot scan is refused. That is the right default —
              # but if block mode is on with no CLAMAV_URL configured, the gate
              # refuses EVERYTHING, and the product looks like "uploads are
              # broken" rather than like a misconfiguration.
              #
              # This exact state reached production on 2026-07-24. Three
              # independent alarms were supposed to catch it — a startup error
              # line, this gauge, and /readyz reporting clamav:false — and ALL
              # THREE were silent, because Prometheus had never scraped the
              # daemon at all (OMOIKANE-1490, fixed 2026-07-26). The rule below
              # is the first of the three that can now actually fire.
              #
              # The daemon's own metric description specifies the threshold:
              # "Alert on > 0 for more than one scrape interval."
              #
              # {sentinel!="boot"} is REQUIRED, not decoration. The daemon
              # emits every described metric twice: the real series, plus a
              # zero-valued sample labelled sentinel="boot" so the HELP text
              # exists in /metrics before any real sample does
              # (metrics.rs:763-770). That file states the rule outright —
              # "Operator PromQL MUST filter {sentinel!=\"boot\"}".
              #
              # Verified against live Prometheus: this gauge currently returns
              # FOUR series for two hosts, one of each pair carrying
              # sentinel="boot". Today the sentinel is pinned at 0 so a bare
              # "> 0" happens to be harmless, but it would double-count the
              # moment the sentinel convention changes, and a rule that is
              # only accidentally correct is not correct.
              alert = "OmoikaneClamavFailClosedMisconfigured"
              expr  = "omoikane_clamav_fail_closed_misconfigured{sentinel!=\"boot\"} > 0"
              for   = "5m"
              labels = {
                severity = "critical"
              }
              annotations = {
                summary     = "omoikane-daemon on {{ $labels.instance }} is fail-closed with no malware scanner"
                description = "The malware gate is in block mode but no CLAMAV_URL is configured on {{ $labels.instance }}, so EVERY file upload will 503 — CVs, offer contracts and inbound mail attachments alike. Users see a broken uploader, not a security message. Check CLAMAV_URL in the daemon-config ConfigMap (daemon repo k8s/daemon/configmap.yaml) and 'curl -s https://app.omoikane.coach/readyz | jq .subsystems.clamav'. Either point it at a reachable clamd or set the gate to log mode deliberately; leaving it here means the product is down for uploads."
              }
            },
            {
              # The other half: the scanner is CONFIGURED but unreachable, so
              # ingests are being rejected one at a time. The daemon's own
              # description of this series: "a sustained non-zero rate on that
              # series means users are being turned away, not protected."
              #
              # Rate-based rather than a gauge, because a single unavailable
              # verdict is a blip (a restart, a timeout) while a sustained rate
              # is an outage the user experiences as "my CV will not upload".
              alert = "OmoikaneClamavRejectingUploads"
              expr  = "sum by (instance) (rate(omoikane_clamav_verdict_total{outcome=\"unavailable\",mode=\"block\",sentinel!=\"boot\"}[15m])) > 0"
              for   = "15m"
              labels = {
                severity = "warning"
              }
              annotations = {
                summary     = "omoikane-daemon on {{ $labels.instance }} is rejecting uploads it could not scan"
                description = "Ingests are being refused because the ClamAV scanner was unreachable or the payload exceeded the scan cap. This is the gate working as designed, but the user experience is a failed upload with no explanation. COVERAGE CAVEAT: handlers/upload.rs does NOT emit this series yet (it calls scan_bytes + verdict_gate by hand), so CV and LinkedIn uploads are invisible here — a quiet reading does NOT mean those paths are healthy."
              }
            },
          ]
        },
        {
          name = "custom-backup"
          rules = [
            # (OmoikaneResticRetentionStale + OmoikaneResticMirrorStale REMOVED
            # 2026-08-18, OMOIKANE-1623: the host restic/backup machinery was
            # retired with the compose estate — DB backup is CNPG barman to
            # s3://cnpg-omoikane with WAL archiving, plus Velero. Their
            # absent()-armed exprs would have fired forever on the vanished
            # heartbeat series.)
            {
              # The estate had ten omoikane timer-driven units and not one had
              # OnFailure=. node_systemd_unit_state is ALREADY scraped (1125
              # series on notrf01dmz01) and nothing consumed it.
              #
              # This is a LEVEL signal — it reports what is true right now.
              # An OnFailure= handler only fires on the TRANSITION into failure,
              # so by construction it can never report a unit that was already
              # failed when the handler was installed. Both are wanted; only
              # this one describes current reality.
              alert = "OmoikaneSystemdUnitFailed"
              expr  = "node_systemd_unit_state{name=~\"omoikane-.*|smoke-harness.*\",state=\"failed\"} == 1"
              for   = "10m"
              labels = {
                severity = "critical"
              }
              annotations = {
                summary     = "systemd unit {{ $labels.name }} is failed on {{ $labels.instance }}"
                description = "An omoikane timer-driven unit is in the failed state. On 2026-07-27 two such units had been failed for hours on both DMZ hosts with nobody aware, and restic retention died silently for 81 days the same way. Check 'systemctl status {{ $labels.name }}' and 'journalctl -u {{ $labels.name }}'."
              }
            },
            {
              # IFRNLLEI01PRD-3027, 5 December 2026: notrf01's off-site etcd
              # snapshot (etcd-snapshot-ship on notrf01dmz05) failed silently the
              # night after the Ubuntu 26.04 reboot, and the Proxenos nightly dump
              # (proxenos-backup on nlpaops01) had timed out four nights in a
              # row. Both read failed in node_systemd_unit_state and nothing
              # consumed it outside the omoikane rule above, which this excludes.
              #
              # NL's own scrape only: the notrf01 nodes also arrive by remote-write
              # (cluster="notrf01", two replicas, sparse), which would fire every
              # failure three times. max by (instance, name) collapses any other
              # overlap. LEVEL signal: a backup timer that is disabled, or a host
              # that exports no systemd state, stays silent here.
              alert = "BackupUnitFailed"
              expr  = "max by (instance, name) (node_systemd_unit_state{state=\"failed\",cluster!~\"notrf01|gr\",name=~\"(?i).*(backup|snapshot).*[.]service\",name!~\"omoikane-.*\"}) == 1"
              for   = "15m"
              labels = {
                severity = "critical"
                tier     = "2"
              }
              annotations = {
                summary     = "backup unit {{ $labels.name }} is failed on {{ $labels.instance }}"
                description = "A backup or snapshot unit ended its last run in the failed state, so its last good copy is getting older. It stays failed until a run succeeds. Read why with 'journalctl -u {{ $labels.name }}' on {{ $labels.instance }}; once fixed, start the unit by hand rather than waiting for the timer. Covers only hosts that export systemd unit state (edge VPS, notrf01 nodes, chatops, IoT, one PVE node)."
              }
            }
          ]
        },
        {
          # nl-nas01 NAS health (IFRNLLEI01PRD-2605 follow-up, 2026-08-24).
          # The NAS ran memory-starved for MONTHS (a 16GB VMM guest left DSM+
          # iSCSI ~3GB; kswapd thrash; iSCSI cmd stalls -> initiator aborts ->
          # ext4 emergency_ro latches across the NL k8s estate) with zero
          # estate visibility. These rules watch the UCD-SNMP series scraped by
          # the snmp-syno job (module `synology` in snmp-exporter.tf).
          # NOTE: SNMP must be ENABLED on DSM (Control Panel -> Terminal & SNMP,
          # SNMPv2c, the estate community) — until then the Absent rule fires
          # as the deliberate reminder.
          name     = "syno-nas-health"
          interval = "1m"
          rules = [
            {
              alert = "SynoNasSwapPressure"
              expr  = "(synoMemAvailSwap / synoMemTotalSwap) < 0.5"
              for   = "15m"
              labels = {
                severity = "critical"
                category = "storage-platform"
                service  = "nl-nas01"
              }
              annotations = {
                summary     = "nl-nas01 swap more than half used — memory-pressure disease conditions"
                description = "UCD memAvailSwap under 50% of memTotalSwap for 15m. During the 2026-08-24 RO-latch storm the NAS sat at 1100/2047 MB swap used with kswapd thrashing while page-cache accounting HID the pressure (free+cached read ~28G with only 3G truly available — which is why this rule keys on swap, not on memAvailReal). Check for oversized VMM guests first (the 16GB nested-PVE guest was the 2026-08-24 cause; the two 4GB arbiters are the standing ceiling)."
                impact      = "Memory-starved iSCSI target stalls writes past initiator timeouts; ext4 emergency_ro latches across the NL k8s estate follow within hours."
              }
            },
            {
              alert = "SynoNasLoadHigh"
              expr  = "synoLaLoadInt{laIndex=\"2\"} > 2500"
              for   = "30m"
              labels = {
                severity = "warning"
                category = "storage-platform"
                service  = "nl-nas01"
              }
              annotations = {
                summary     = "nl-nas01 sustained 5-min load >25"
                description = "UCD laLoadInt (5-min, x100) above 2500 for 30m. The 2026-08-24 storm ran at load 34-81. Sustained high load alone (memory healthy) marks heavy IO; combined with SynoNasMemoryLow it is the RO-latch signature."
                impact      = "iSCSI/NFS latency for the whole NL estate; CSI mkfs/stage operations exceed their 2-min gRPC deadline above ~load 45."
              }
            },
            {
              alert = "SynoNasSnmpAbsent"
              expr  = "absent(synoMemAvailReal)"
              for   = "30m"
              labels = {
                severity = "warning"
                category = "storage-platform"
                service  = "nl-nas01"
              }
              annotations = {
                summary     = "nl-nas01 SNMP metrics absent — NAS health is unmonitored"
                description = "No synoMemAvailReal series. Either SNMP is not yet enabled on DSM (Control Panel -> Terminal & SNMP -> enable SNMPv2c with the estate community), the snmp-syno scrape target is wrong, or the exporter is down. The NAS rules above are BLIND while this fires."
                impact      = "A repeat of the 2026-08-24 memory-starvation disease would again be invisible until PVCs latch read-only."
              }
            },
          ]
        },
        {
          # Territory Grounder outside-in liveness (TG-565). The 2026-09-16 outage: a host reboot left the
          # whole TG stack down 57h and nothing noticed, because TG's own alerting dies with it. These rules
          # look from OUTSIDE via the territory-grounder-public blackbox job (scrape-estate.tf).
          # tier="1" + critical -> page-tier1 -> ntfy push (owner-ruled 2026-09-18: "ntfy"), plus Matrix/YouTrack.
          name     = "territory-grounder"
          interval = "1m"
          rules = [
            {
              # Fires on the ORIGIN path: that is what an operator and every inbound webhook use. 5m so a
              # deploy's container recreate (~35s boot) never pages.
              alert = "TerritoryGrounderDown"
              expr  = "probe_success{job=\"territory-grounder-public\",path=\"origin\"} == 0"
              for   = "5m"
              labels = {
                severity = "critical"
                tier     = "1"
                service  = "territory-grounder"
              }
              annotations = {
                summary     = "Territory Grounder is DOWN: /api/healthz unreachable through the console origin (5m)"
                description = "The blackbox probe of {{ $labels.instance }} fails. Compare the path=direct series: direct also 0 means TG itself is down on nltg01 (ssh in, docker ps -a; systemctl status tg-stack re-runs docker compose up -d); direct 1 means the proxy/DNS path is broken and TG is up. While this fires TG triages nothing and heals nothing."
              }
            },
            {
              # The watcher needs watching: if the scrape job or the blackbox exporter dies, probe_success
              # goes ABSENT (not 0) and the rule above cannot fire.
              alert = "TerritoryGrounderProbeAbsent"
              expr  = "absent(probe_success{job=\"territory-grounder-public\",path=\"origin\"})"
              for   = "10m"
              labels = {
                severity = "critical"
                service  = "territory-grounder"
              }
              annotations = {
                summary     = "Territory Grounder outside-in probing has stopped (10m)"
                description = "No probe_success series for job=territory-grounder-public. The blackbox exporter (nlclaude01:9115) is down or the scrape job was removed; while this is true TerritoryGrounderDown cannot fire."
              }
            },
          ]
        },
        {
          # Atlantis (IFRNLLEI01PRD-2983): atlantis (:4141, this repo) and atlantis-no
          # (:4142, notrf01) on nlatlantis01 crash-looped 2026-10-25 -> 11-04
          # ("tofu not found in $PATH" after a watchtower image update) and nothing
          # noticed: no k8s MR could be planned or applied for 10 days. Probed from
          # outside via the atlantis-health blackbox job (scrape-estate.tf).
          name     = "atlantis"
          interval = "1m"
          rules = [
            {
              # 15m so a watchtower image update or compose restart (~10 s) never fires.
              alert = "AtlantisDown"
              expr  = "probe_success{job=\"atlantis-health\"} == 0"
              for   = "15m"
              labels = {
                severity = "warning"
                service  = "atlantis"
              }
              annotations = {
                summary     = "Atlantis is down: {{ $labels.instance }} unreachable (15m)"
                description = "No k8s MR can be planned or applied while this fires. On nlpve04: pct exec 101100107 -- docker ps; docker logs --tail 20 atlantis (or atlantis-no). Compose: /srv/atlantis/docker-compose.yml = docker/nlatlantis01/atlantis/ in this repo. 2026-11-04 cause was a missing /usr/local/bin/tofu mount after an atlantis:latest update."
              }
            },
            {
              # The watcher needs watching: if the scrape job or blackbox exporter dies,
              # probe_success goes ABSENT (not 0) and AtlantisDown cannot fire.
              alert = "AtlantisProbeAbsent"
              expr  = "absent(probe_success{job=\"atlantis-health\"})"
              for   = "30m"
              labels = {
                severity = "warning"
                service  = "atlantis"
              }
              annotations = {
                summary     = "Atlantis liveness probing has stopped (30m)"
                description = "No probe_success series for job=atlantis-health. The blackbox exporter (nlclaude01:9115) is down or the scrape job was removed; while this is true AtlantisDown cannot fire."
              }
            },
          ]
        },
        {
          # GR family phone lines (grskg02sip01, Alcatel IP2215 -> Yuboto). On 4, 8,
          # 19, 22-23 and 29 September 2026 both lines failed every registration
          # refresh for hours (provider side: the defra01agri01 Yuboto trunk went
          # Unreachable in the same hours) and nothing alerted: GR LibreNMS only
          # pings the phone. Producer: ~/scripts/gr-sip-registration-metrics.py
          # on nlclaude01 (cron */5), parsing the phone's syslog on
          # grsyslogng01; it fails closed, so a dead producer shows as
          # GrSipMetricsStale, never as zeros. Blind spot: the phone's log is NOT
          # a registration state; during the 7-11 August lockout (registration
          # refused for 3.5 days) it logged nothing, so a line that is simply DOWN
          # is not covered here (needs the phone's status page). Runbook:
          # infrastructure/gr/production native/grskg02sip01/CLAUDE.md.
          name = "gr-sip-phone"
          rules = [
            {
              alert = "GrSipRegistrationFlapping"
              expr  = "gr_sip_register_failures_30m >= 3"
              for   = "10m"
              labels = {
                severity = "warning"
                service  = "gr-sip-phone"
              }
              annotations = {
                summary     = "GR phone line {{ $labels.line }} keeps failing SIP registration ({{ $value }} in 30 min)"
                description = "grskg02sip01 account {{ $labels.account }} ({{ $labels.line }}) logged {{ $value }} 'Register account: Failed' in 30 min; calls to it fail in each gap. Both lines at once = Yuboto or the GR WAN: compare defra01agri01 'docker logs ng_asterisk | grep Unreachable' (Yuboto from Frankfurt). NEVER probe via Yuboto portal logins (30-min lockout kills all lines)."
              }
            },
            {
              # A call the phone still counts as active after 2 h (operator limit,
              # 4 October 2026): a handset left off its base or a call that never
              # ended. While it lasts the phone refuses every settings save and its
              # own web reboot. Push only, never an automatic reboot: in the logs
              # since 2024 the counter stayed up for over 2 h about weekly and nearly
              # always cleared by itself, sometimes during real long calls.
              alert = "GrSipCallOpenTooLong"
              expr  = "gr_sip_open_call_age_seconds > 7200"
              for   = "5m"
              labels = {
                severity = "critical"
                tier     = "1"
                service  = "gr-sip-phone"
              }
              annotations = {
                summary     = "GR phone: a call has been open for {{ $value | humanizeDuration }}"
                description = "grskg02sip01 has counted a call as active for over 2 h (gr_sip_call_counter > 0). Check its syslog on grsyslogng01 (/mnt/logs/syslog-ng/grskg02sip01/) for a real long call first. If it is stuck: ask the family to put the handset back on its base; otherwise power-cycle the base via Home Assistant switch.gr_alcatel_socket (off ~15 s, on; lines back in ~1 min). Runbook: gr repo native/grskg02sip01/README.md."
              }
            },
            {
              alert = "GrSipMetricsStale"
              expr  = "time() - gr_sip_metrics_last_run_timestamp_seconds > 1800 or absent(gr_sip_metrics_last_run_timestamp_seconds)"
              for   = "10m"
              labels = {
                severity = "warning"
                service  = "gr-sip-phone"
              }
              annotations = {
                summary     = "GR phone registration metrics are not being refreshed"
                description = "gr-sip-registration-metrics.py on nlclaude01 has not completed in 30 min (log: ~/logs/gr-sip-registration-metrics.log), usually ssh to grsyslogng01 failing (NL-GR partition?). While this fires the gr-sip-phone alerts are blind."
              }
            },
          ]
        },
        {
          # Mail and calendar sync of both Twenty CRMs: the relationship board
          # (twenty.example.net, nltwenty01) and the MeshSat Support desk
          # (twenty.meshsat.net, notrf01). Twenty marks a channel
          # FAILED_INSUFFICIENT_PERMISSIONS on ONE bad IMAP/CalDAV answer and never
          # retries it (its relaunch crons only retry FAILED_UNKNOWN). Unalerted twice:
          # the owner's board mail 16-26 Sep 2026 and his board calendar 30 Aug-10 Nov
          # 2026 (MESHSAT-1863). A Redis recreation also drops every BullMQ cron and
          # all sync stops silently (12 Oct 2026, IFRNLLEI01PRD-2933). Producer:
          # ~/scripts/twenty-sync-metrics.py on nlclaude01 (cron hourly, read-only
          # SELECTs + Redis ZCARD); it fails closed per CRM, so a dead producer shows
          # as TwentySyncMetricsStale, never as zeros. tier 2 = the quiet ntfy topic.
          name = "twenty-sync"
          rules = [
            {
              # 2 h: a FAILED_UNKNOWN that Twenty relaunches by itself (every 30 min)
              # clears before this fires; FAILED_INSUFFICIENT_PERMISSIONS never does.
              alert = "TwentyChannelSyncFailed"
              expr  = "twenty_channel_failed == 1"
              for   = "2h"
              labels = {
                severity = "critical"
                tier     = "2"
                service  = "twenty"
              }
              annotations = {
                summary     = "Twenty {{ $labels.crm }}: {{ $labels.kind }} sync of {{ $labels.handle }} is dead ({{ $labels.status }})"
                description = "The {{ $labels.kind }} channel of {{ $labels.handle }} on the Twenty {{ $labels.crm }} is {{ $labels.status }} / {{ $labels.stage }} and Twenty will not retry it, so new mail or events stop arriving. Check the source first (Proton bridge for IMAP, Nextcloud for CalDAV), then re-arm: board = SQL on core.messageChannel / core.calendarChannel (syncStatus ACTIVE, stage *_LIST_FETCH_PENDING), recipe in docker/nltwenty01/twenty/CLAUDE.md; desk = same tables in CNPG meshsat-twenty-main. If it fails again within minutes, reconnect the account in Settings > Accounts. A calendar re-sync re-imports pre-2026 events: re-run migration/purge-pre-2026.sql (owner ruling 29 Aug 2026)."
              }
            },
            {
              # syncedAt moves on every fetch, also when nothing is new (mail ~every
              # 5 min, calendar ~every 5 min), so 6 h without it = the channel is not
              # being polled at all (crons gone, worker wedged, source unreachable).
              alert = "TwentyChannelNotSyncing"
              expr  = "(time() - twenty_channel_last_synced_timestamp_seconds) > 21600 and on (crm, kind, handle) twenty_channel_sync_enabled == 1"
              for   = "30m"
              labels = {
                severity = "critical"
                tier     = "2"
                service  = "twenty"
              }
              annotations = {
                summary     = "Twenty {{ $labels.crm }}: {{ $labels.kind }} of {{ $labels.handle }} last synced {{ $value | humanizeDuration }} ago"
                description = "Sync is enabled but the channel has not been fetched for over 6 h. Check the worker logs (board: docker logs twenty-worker on nltwenty01; desk: kubectl --context notrf01 -n meshsat-twenty logs deploy/twenty-worker), the cron registration (TwentyCronJobsMissing) and the source (Proton bridge / Nextcloud)."
              }
            },
            {
              alert = "TwentyCronJobsMissing"
              expr  = "twenty_cron_repeat_jobs == 0"
              for   = "30m"
              labels = {
                severity = "critical"
                tier     = "2"
                service  = "twenty"
              }
              annotations = {
                summary     = "Twenty {{ $labels.crm }}: no BullMQ cron jobs registered, all mail and calendar sync is stopped"
                description = "bull:cron-queue:repeat is empty, usually after Redis was recreated. Board: cd /srv/twenty && docker compose exec -T server yarn command:prod cron:register:all (no restart needed). Desk: the same command in deploy/twenty-server on notrf01."
              }
            },
            {
              alert = "TwentySyncMetricsStale"
              expr  = "time() - twenty_sync_metrics_last_run_timestamp_seconds > 10800 or absent(twenty_sync_metrics_last_run_timestamp_seconds{crm=\"board\"}) or absent(twenty_sync_metrics_last_run_timestamp_seconds{crm=\"desk\"})"
              for   = "15m"
              labels = {
                severity = "warning"
                service  = "twenty"
              }
              annotations = {
                summary     = "Twenty sync metrics are not being refreshed ({{ $labels.crm }})"
                description = "twenty-sync-metrics.py on nlclaude01 has not completed for this CRM in 3 h (log: ~/logs/twenty-sync-metrics.log): ssh root@nltwenty01 or kubectl --context notrf01 failing. While this fires the twenty-sync alerts are blind for that CRM."
              }
            },
          ]
        },
      ]
    }
  }
}
