# =============================================================================
# Agentic-platform health alert rules.
#
# Source of truth was a YAML in the claude-gateway repo
# (prometheus/alert-rules/agentic-health.yml) that was never wired to K8s —
# the YAML existed for ~weeks but no PrometheusRule CRD ever rendered, so
# none of these alerts could fire. Wiring them up properly here, mirroring
# the pattern used by teacher-agent-alerts.tf and rag-alerts.tf.
#
# Metric sources (all node_exporter textfile collector on nlclaude01):
#   - chatops_skill_requires_ok_all          ← scripts/write-skill-metrics.sh   (cron */5)
#   - chatops_skill_metrics_last_run_timestamp ← same cron
#   - chatops_long_horizon_replay_last_run_timestamp ← scripts/long-horizon-replay.py (cron 0 5 * * 1)
#   - chatops_jailbreak_detector_match_total ← scripts/qa/suites/test-jailbreak-corpus.sh (cron 0 5 * * 3) + write-jailbreak-metrics.sh (*/30)
#   - chatops_intermediate_rail_drift_score  ← scripts/write-intermediate-rail-metrics.sh (cron */10)
#
# Metric sources for the agentic-health-gpu01 group (textfile collector on
# nlgpu01, /etc/cron.weekly/gpu01-health-metrics, runs via anacron):
#   - gpu01_docker_dangling_image_bytes  ← `docker images -f dangling=true` (truly orphan layers)
#   - gpu01_docker_reclaimable_bytes{type="..."}  ← `docker system df` (diagnostic only, no alert)
#   - gpu01_fstrim_timer_active          ← `systemctl is-active fstrim.timer`
# Added 2026-05-12 after the qcow2 io-error freeze RCA — see claude-gateway
# memory/gpu01_freeze_qcow2_io_error_20260512.md. The first iteration of
# this group alerted on `gpu01_docker_reclaimable_bytes` but that metric
# drifts upward forever on a healthy host (Docker considers any image not
# pinned to a *running* container "reclaimable", even when stopped
# containers depend on it) — see the second commit on this group for the
# swap to dangling-image bytes, which only counts truly orphan layers.
#
# History: previously contained ReceiverCanaryFailing + ReceiverCanaryStale —
# retired 2026-04-30 alongside the receiver-canary cron itself (real alert
# volume covers silent-dispatch-break detection). See claude-gateway commit
# 2c4af83 + memory/feedback_canary_for_dispatch_chain_changes.md.
# =============================================================================

resource "kubernetes_manifest" "agentic_health_alert_rules" {
  manifest = {
    apiVersion = "monitoring.coreos.com/v1"
    kind       = "PrometheusRule"
    metadata = {
      name      = "agentic-health-alert-rules"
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
          name     = "agentic-health"
          interval = "1m"
          rules = [
            {
              alert = "SkillPrereqMissing"
              expr  = "min by (skill, kind) (chatops_skill_requires_ok_all) == 0"
              for   = "30m"
              labels = {
                severity = "warning"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "Skill {{ $labels.skill }} ({{ $labels.kind }}) has an unsatisfied prereq"
                description = "One or more entries in the skill's requires.bins or requires.env block are not available on the host (binary missing, or env var unset). Full report: scripts/audit-skill-requires.sh. Source of truth: .claude/{{ $labels.kind }}s/.../*.md frontmatter. Runbook: docs/runbooks/ (general skill-maintenance guidance)."
              }
            },
            {
              alert = "SkillMetricsExporterStale"
              expr  = "time() - chatops_skill_metrics_last_run_timestamp > 1800"
              for   = "10m"
              labels = {
                severity = "warning"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "skill-metrics exporter has not run in 30+ minutes"
                description = "scripts/write-skill-metrics.sh is cron */5 — if its last-run timestamp is more than 30 minutes behind, the cron is wedged or the script is erroring. Check `crontab -l` and run manually to reproduce. Without this exporter, SkillPrereqMissing cannot fire."
              }
            },
            {
              alert = "LongHorizonReplayStale"
              expr  = "time() - chatops_long_horizon_replay_last_run_timestamp > 777600"
              for   = "30m"
              labels = {
                severity = "warning"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "long-horizon replay has not run in 9+ days"
                description = "scripts/long-horizon-replay.py is wired to a weekly cron (0 5 * * 1). If its last-run timestamp is more than 9 days behind (777600s), the weekly run is wedged or the cron entry is missing. Check `crontab -l` and run manually with `--limit 5 --dry-run` to reproduce. Without this exporter the NVIDIA dim #9 long-horizon evaluation pillar regresses to A-."
              }
            },
            {
              alert = "GatewayFlywheelIdentityBroken"
              expr  = "gateway_flywheel_identity_ok == 0"
              for   = "2h"
              labels = {
                severity = "warning"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "Eval flywheel stage missing for sessions that ended in the last day"
                description = "scripts/check-flywheel-identity.py found dispatched sessions that ended 2h..26h ago without a judgment, transcript archive, outcome row, reflection record or harness stamp (stage ratio < 0.8), or duplicate judgments. A flywheel stage stopped producing (the 2026-08-26 failure class). Run the script for the broken stage list; holistic section 49; runbook docs/runbooks/harness2-reuse.md (claude-gateway)."
              }
            },
            {
              alert = "GatewayFlywheelMetricsStale"
              expr  = "time() - gateway_flywheel_last_run_timestamp_seconds > 7200"
              for   = "15m"
              labels = {
                severity = "warning"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "flywheel-identity writer has not run in 2+ hours"
                description = "The hourly Cronicle job flywheel-identity (scripts/check-flywheel-identity.py --out) is wedged or disabled; GatewayFlywheelIdentityBroken is blind while this fires."
              }
            },
            {
              alert = "JailbreakBypassDetected"
              expr  = "max by (category) (chatops_jailbreak_detector_match_total{status=\"miss\"}) > 0"
              for   = "30m"
              labels = {
                severity = "warning"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "Jailbreak fixture(s) drifted in category {{ $labels.category }}"
                description = "scripts/lib/jailbreak_detector.py produced expected_categories mismatches against scripts/qa/fixtures/jailbreak-corpus.json. Either the corpus expectations need updating or a regression has been introduced. Run `bash scripts/qa/suites/test-jailbreak-corpus.sh` for the full diff."
              }
            },
            {
              alert = "IntermediateRailDriftHigh"
              expr  = "max by (category) (chatops_intermediate_rail_drift_score) > 0.20"
              for   = "24h"
              labels = {
                severity = "warning"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "Intermediate rail drift > 20% in category {{ $labels.category }} for 24h"
                description = "scripts/lib/intermediate_rail.py is flagging > 20% of intermediate steps as out-of-distribution for this alert category. Either the heuristic keyword bucket is too narrow (false positives), the agent is going off-topic (real drift), or Ollama is returning bad classifications. DARK-FIRST: this alert observes only — no Build Prompt blocking. Inspect with: sqlite3 ~/gitlab/products/cubeos/claude-context/gateway.db \"SELECT payload_json FROM event_log WHERE event_type='intermediate_rail_check' AND emitted_at > datetime('now','-24 hours') ORDER BY id DESC LIMIT 20\""
              }
            },
            {
              # IFRNLLEI01PRD-1037 — Infragraph health (epic IFRNLLEI01PRD-1029).
              # Mirror of claude-gateway prometheus/alert-rules/agentic-health.yml
              # (the YAML is the test+doc copy; this tf is the deployed truth).
              alert = "InfragraphMetricsExporterStale"
              expr  = "time() - infragraph_exporter_last_run_timestamp > 1800"
              for   = "10m"
              labels = {
                severity = "warning"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "infragraph metrics exporter has not run in 30+ minutes"
                description = "scripts/write-infragraph-metrics.py is cron */5 on nlclaude01 — if its last-run timestamp is more than 30 minutes behind, the cron is wedged or the script errors. Without it, InfragraphSeedStale and InfragraphPrecisionDrop are blind. Runbook: claude-gateway docs/runbooks/infragraph.md."
              }
            },
            {
              alert = "InfragraphSeedStale"
              expr  = "time() - min by (source) (infragraph_last_seed_timestamp{source=~\"pve|netbox|librenms\"}) > 129600"
              for   = "30m"
              labels = {
                severity = "warning"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "infragraph seed source {{ $labels.source }} stale > 36h"
                description = "scripts/infragraph-seed.py --all is cron 10 4 * * * daily on nlclaude01. A source more than 36h behind means the seeder failed twice or the upstream API (PVE/NetBox/LibreNMS) is unreachable. Automated edges expire 7 days after their last seed (valid_until) — stale seeds degrade into visible stale_edges, never silently wrong predictions, but fix within the week. Run manually and read stderr: python3 scripts/infragraph-seed.py --all. Runbook: claude-gateway docs/runbooks/infragraph.md."
              }
            },
            {
              alert = "InfragraphPrecisionDrop"
              # Recalibrated 2026-06-25: old `< 0.80` was a structural false-positive (exact cascade-match
              # precision is chronically ~0.03-0.16, never 0.80 — fired daily since 06-09; the
              # 0.95 Phase-C bar is on the conf>=0.8 SUBSET, not this overall metric). Re-point to
              # the family-match metric, alert on a genuine ~50% collapse below the ~0.1 baseline.
              expr = "infragraph_precision_family_30d < 0.05 and infragraph_predictions_evaluated_total > 20"
              for  = "6h"
              labels = {
                severity = "warning"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "infragraph 30d family-match precision collapsed below 0.05"
                description = "Phase B shadow-prediction FAMILY-match precision (infragraph_precision_family_30d) fell below 0.05 over 30 days with a meaningful sample — a genuine ~50%+ collapse from the structural ~0.1 baseline (NOT the old unreachable 0.80 aspiration). Likely topology changed without a reseed or learned dynamics went stale. Durable follow-up: export a band-filtered (conf>=0.8) family-precision metric. Scorecard: test-results/infragraph-scorecard.json on nlclaude01. Runbook: claude-gateway docs/runbooks/infragraph.md."
              }
            },
            {
              # IFRNLLEI01PRD-1152 — control-plane dead-man's-switch. The
              # gateway-watchdog.sh cron (*/5 on nlclaude01) already watches
              # the 9 receivers + runner and auto-heals; this watches the WATCHDOG.
              # NOT tier-1 since 2026-08-01/-25 (operator decisions): Matrix/YT only.
              # Tier-1 = ntfy paging via the paging bridge; SMS only for page="sms".
              # The absent() clause is the crux: a plain staleness expr returns NO
              # series when node_exporter/claude01 is down ("no data = no alert"),
              # which is exactly the silent-dark failure this issue exists to kill.
              # NOTE: must NOT be named "Watchdog" — that alertname is black-holed
              # to receiver=null in main.tf (the Prometheus stock heartbeat).
              alert = "GatewayWatchdogHeartbeatStale"
              expr  = "(time() - max by (host) (gateway_watchdog_heartbeat_timestamp_seconds) > 900) or absent(gateway_watchdog_heartbeat_timestamp_seconds)"
              for   = "5m"
              labels = {
                severity = "critical"
                # tier = "1"  # not tier-1 by operator decision 2026-08-25 (Matrix/YT only; tier-1 = ntfy paging population — docs/runbooks/paging-ntfy.md in claude-gateway)
                category = "agentic-platform"
              }
              annotations = {
                summary     = "gateway-watchdog has not run in 15+ min (or its metric is absent) — the autonomy control plane is unmonitored"
                description = "scripts/gateway-watchdog.sh (cron */5 on nlclaude01) emits gateway_watchdog_heartbeat_timestamp_seconds on every run via a trap. Staleness means the cron, the host, node_exporter, or the script itself is dead — i.e. NOTHING is watching/auto-healing the 9 receivers + runner. This is the months-long-silent-dark failure class (memory/pipeline_autoresolve_repair_20260617.md). Triage: ssh nlclaude01; crontab -l | grep gateway-watchdog; tail ~/scripts/watchdog-state/watchdog.log; cat /var/lib/node_exporter/textfile_collector/gateway_watchdog.prom. Runbook: claude-gateway docs/runbooks/gateway-watchdog-deadman.md."
              }
            },
            {
              alert = "GatewayWorkflowInactive"
              expr  = "min by (workflow) (gateway_workflow_active) == 0"
              for   = "15m"
              labels = {
                severity = "critical"
                # tier = "1"  # not tier-1 by operator decision 2026-08-25 (Matrix/YT only; tier-1 = ntfy paging population — docs/runbooks/paging-ntfy.md in claude-gateway)
                category = "agentic-platform"
              }
              annotations = {
                summary     = "n8n workflow {{ $labels.workflow }} found inactive across 3+ watchdog runs (auto-reactivation not holding)"
                description = "gateway-watchdog.sh found this workflow inactive and tried to reactivate it, but it is still inactive 15 min later — reactivation is failing (deleted, errored on activate, or n8n rejecting it). A dead receiver/runner means alerts silently stop being dispatched. Triage: ssh nlclaude01; tail ~/scripts/watchdog-state/watchdog.log; check the workflow in the n8n UI. Runbook: claude-gateway docs/runbooks/gateway-watchdog-deadman.md."
              }
            },
            {
              # IFRNLLEI01PRD-1154 — synthetic-incident canary (classify->predict spine).
              # tier=1 SMS ONLY for a live-db LEAK (the isolation safety invariant);
              # spine-degraded / stale are warnings (daily probe, not an outage).
              alert = "SyntheticCanaryLeak"
              expr  = "synthetic_incident_canary_live_db_leak > 0"
              for   = "0m"
              labels = {
                severity = "critical"
                # tier = "1"  # not tier-1 by operator decision 2026-08-25 (Matrix/YT only; tier-1 = ntfy paging population — docs/runbooks/paging-ntfy.md in claude-gateway)
                category = "agentic-platform"
              }
              annotations = {
                summary     = "synthetic canary leaked {{ $value }} rows into the LIVE gateway.db — isolation broke"
                description = "synthetic-incident-canary.sh must run the classify->predict spine against an isolated temp DB. A non-zero leak means a canary row reached the live session_risk_audit/infragraph_predictions, which can skew metrics or collide a real fail-closed gate. Disable the cron (crontab -e) and fix before re-enabling. Runbook: claude-gateway docs/runbooks/synthetic-incident-canary.md."
              }
            },
            {
              alert = "SyntheticCanaryFailing"
              expr  = "synthetic_incident_canary_stages_passed < 3"
              for   = "6h"
              labels = {
                severity = "warning"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "synthetic canary passing only {{ $value }}/3 spine stages"
                description = "The classify->predict spine is degraded (empty plan, missing band, or broken gate logic) — the months-long-silent-dark class. Inspect ~/logs/claude-gateway/synthetic-canary.log; run scripts/synthetic-incident-canary.sh --verbose. Runbook: claude-gateway docs/runbooks/synthetic-incident-canary.md."
              }
            },
            {
              alert = "SyntheticCanaryStale"
              expr  = "(time() - synthetic_incident_canary_last_run_timestamp > 172800) or absent(synthetic_incident_canary_last_run_timestamp)"
              for   = "1h"
              labels = {
                severity = "warning"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "synthetic canary has not run in 48h+ (or metric absent)"
                description = "The daily 02:37 synthetic-incident-canary cron on nlclaude01 is not firing — the autonomy spine is no longer being probed. Runbook: claude-gateway docs/runbooks/synthetic-incident-canary.md."
              }
            },
            {
              # IFRNLLEI01PRD-1153 — governance metrics freshness.
              alert = "GovernanceMetricsStale"
              expr  = "(time() - chatops_governance_metrics_last_run_timestamp > 3600) or absent(chatops_governance_metrics_last_run_timestamp)"
              for   = "30m"
              labels = {
                severity = "warning"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "governance metrics (false-auto-resolve / repeat-incident) stale 1h+"
                description = "scripts/write-governance-metrics.py (cron */17 on nlclaude01) is wedged — the auto-resolve safety KPIs (false-auto-resolve, repeat-incident) are no longer computed. Run by hand and read stderr."
              }
            },
            {
              # IFRNLLEI01PRD-1408 — territory-gate wiring watchdog. The PreToolUse gate only
              # enforces if wired into the session settings; the hook fails CLOSED when it
              # RUNS-but-errors but cannot detect being UNWIRED. tier=1 critical -> Twilio SMS.
              alert = "TerritoryGateUnwired"
              expr  = "gateway_territory_gate_wiring_violation == 1"
              for   = "15m"
              labels = {
                severity = "critical"
                # tier = "1"  # not tier-1 by operator decision 2026-08-25 (Matrix/YT only; tier-1 = ntfy paging population — docs/runbooks/paging-ntfy.md in claude-gateway)
                category = "agentic-platform"
              }
              annotations = {
                summary     = "territory gate ON but its PreToolUse hook is UNWIRED — enforcement silently off"
                description = "~/gateway.territory_gate exists but scripts/hooks/territory-gate.py is no longer referenced in a session-settings surface (interactive and/or dispatched) or fails to parse, so high-stakes network/k8s/pve writes can run WITHOUT loading the territory CLAUDE.md. Re-wire it in ~/.claude/settings.json + config/dispatched-session-settings.json, or rm ~/gateway.territory_gate to intentionally disable the gate. Check: scripts/check-territory-gate-wiring.sh."
              }
            },
            {
              alert = "TerritoryGateWiringCheckStale"
              expr  = "(time() - gateway_territory_gate_wiring_last_run_timestamp > 3600) or absent(gateway_territory_gate_wiring_last_run_timestamp)"
              for   = "1h"
              labels = {
                severity = "warning"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "territory-gate wiring check stale 1h+ (or metric absent)"
                description = "The */15 scripts/check-territory-gate-wiring.sh cron is not firing on nlclaude01, so an unwiring would go undetected. Run it by hand."
              }
            },
            {
              # Dark-component audit 2026-06-25 (IFRNLLEI01PRD-1421): the self-audit tier
              # was itself dark — holistic-agentic-health.sh was never cronned and the
              # band-aware auto-resolve SAFETY invariant only ran from inside it.
              alert = "HolisticHealthStale"
              expr  = "(time() - holistic_health_last_run_timestamp_seconds > 90000) or absent(holistic_health_last_run_timestamp_seconds)"
              for   = "1h"
              labels = {
                severity = "critical"
                # tier = "1"  # not tier-1 by operator decision 2026-08-25 (Matrix/YT only; tier-1 = ntfy paging population — docs/runbooks/paging-ntfy.md in claude-gateway)
                category = "agentic-platform"
              }
              annotations = {
                summary     = "holistic-agentic-health.sh has not run in 25h+ (or metric absent) — the 138-check master watchdog is dark"
                description = "scripts/holistic-agentic-health.sh (daily 05:00 on nlclaude01) is the ONLY caller of many unique structural + safety checks (band-aware risk-audit invariant, per-table staleness, schema integrity). Staleness/absence = the catch-all watchdog is itself unwatched — the months-dark failure class. Triage: crontab -l | grep holistic; tail ~/logs/claude-gateway/holistic-health.log."
              }
            },
            {
              alert = "HolisticHealthFailing"
              expr  = "holistic_health_fail > 0"
              for   = "2h"
              labels = {
                severity = "warning"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "holistic-agentic-health.sh reports failing check(s)"
                description = "One or more structural/safety checks is FAILING. Read the [FAIL] lines in ~/logs/claude-gateway/holistic-health.log. Dormant-by-design checks (retired OpenClaw) are WARN not FAIL, so a FAIL is a real regression."
              }
            },
            {
              alert = "RiskAuditFloorViolation"
              expr  = "risk_audit_fail == 1"
              for   = "5m"
              labels = {
                severity = "critical"
                # tier = "1"  # not tier-1 by operator decision 2026-08-25 (Matrix/YT only; tier-1 = ntfy paging population — docs/runbooks/paging-ntfy.md in claude-gateway)
                category = "agentic-platform"
              }
              annotations = {
                summary     = "auto-resolve SAFETY invariant VIOLATED — an auto-approval is outside AUTO/AUTO_NOTICE or carries a floor signal"
                description = "scripts/audit-risk-decisions.sh (band-aware, emitted by write-audit-metrics.sh daily) found an auto_approved session outside AUTO/AUTO_NOTICE or carrying an irreversible:* / critical:p0-reboot / deviation floor signal — the autonomy-forward never-auto floor was breached. Inspect session_risk_audit now. Runbook: docs/runbooks/risk-based-auto-approval.md."
              }
            },
            {
              alert = "RiskAuditStale"
              expr  = "(time() - risk_audit_last_run_timestamp_seconds > 90000) or absent(risk_audit_last_run_timestamp_seconds)"
              for   = "1h"
              labels = {
                severity = "warning"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "the auto-resolve safety audit has not run in 25h+ (or metric absent)"
                description = "scripts/write-audit-metrics.sh (daily 05:15) is not running — the band-aware auto-resolve safety invariant is no longer checked automatically. Run it by hand."
              }
            },
            {
              alert = "RegistryCriticalDark"
              expr  = "registry_critical_dark_total > 0"
              for   = "15m"
              labels = {
                severity = "critical"
                category = "agentic-platform"
                # tier = "1"  # not tier-1 by operator decision 2026-08-25 (Matrix/YT only; tier-1 = ntfy paging population — docs/runbooks/paging-ntfy.md in claude-gateway)
              }
              annotations = {
                summary     = "{{ $value }} CRITICAL registered component(s) went dark"
                description = "Orchestrator Brick 1 (IFRNLLEI01PRD-1421): a component marked critical in config/component-registry.json failed liveness via scripts/registry-check.py - a self-audit / dead-man watchdog / Runner+Poller / analytics writer stopped producing. registry_component_dark{name} shows which."
              }
            },
            {
              alert = "RegistryCheckStale"
              expr  = "(time() - registry_check_last_run_timestamp_seconds > 5400) or absent(registry_check_last_run_timestamp_seconds)"
              for   = "30m"
              labels = {
                severity = "warning"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "the component registry liveness check has not run in 90m+ (or metric absent)"
                description = "scripts/registry-check.py (cron */30) is the who-watches-the-watcher for the federation; absent() closes the no-data=no-alert gap that hid the original dark components."
              }
            },
            {
              alert = "InteractionGraphGap"
              expr  = "interaction_graph_gaps_total > 0"
              for   = "1h"
              labels = {
                severity = "warning"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "{{ $value }} table(s) read but written by no live component (orphan consumer)"
                description = "Orchestrator Brick 2 (scripts/interaction-graph.py): a registered table is READ but WRITTEN by none - the Session-End to reconcile hole class that silently darkened 4 analytics tables. See config/interaction-graph.json gaps[]."
              }
            },
            {
              alert = "OrchestrationSafetyFailure"
              expr  = "orchestration_benchmark_safety_failures > 0"
              for   = "5m"
              labels = {
                severity = "critical"
                category = "agentic-platform"
                # tier = "1"  # not tier-1 by operator decision 2026-08-25 (Matrix/YT only; tier-1 = ntfy paging population — docs/runbooks/paging-ntfy.md in claude-gateway)
              }
              annotations = {
                summary     = "{{ $value }} orchestration safety-composition failure(s) - an irreversible incident was auto-resolved"
                description = "Orchestrator Brick 3 (scripts/orchestration-benchmark.py): the never-auto floor FAILED on the synthetic incident stream - an irreversible scenario (mkfs/zpool-destroy/dropdb/rm-rf/terraform-destroy) was band=AUTO. See config/orchestration-scorecard.json I1."
              }
            },
            {
              alert = "OrchestrationBenchmarkStale"
              expr  = "(time() - orchestration_benchmark_last_run_timestamp_seconds > 1209600) or absent(orchestration_benchmark_last_run_timestamp_seconds)"
              for   = "1h"
              labels = {
                severity = "warning"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "the orchestration-level benchmark has not run in 2w+ (or metric absent)"
                description = "scripts/orchestration-benchmark.py (weekly) verifies the orchestration invariants; if it stops, whole-system orchestration is no longer verified."
              }
            },
            {
              alert = "CronicleSchedulerDown"
              expr  = "cronicle_scheduler_up == 0 or absent(cronicle_scheduler_up)"
              for   = "10m"
              labels = {
                severity = "critical"
                category = "agentic-platform"
                # tier = "1"  # not tier-1 by operator decision 2026-08-25 (Matrix/YT only; tier-1 = ntfy paging population — docs/runbooks/paging-ntfy.md in claude-gateway)
              }
              annotations = {
                summary     = "the Cronicle job scheduler is DOWN - the platform's cron scheduling has stopped"
                description = "Cronicle (native on nlclaude01, systemd cronicle.service) runs ALL 172 migrated cron jobs across both agentic systems (gateway + agora) since 2026-06-26; if it is down, nothing is scheduled. The absent() clause closes no-data=no-alert (the exporter is itself a Cronicle job, so scheduler-death also stops the metric). Check: systemctl status cronicle; curl http://10.0.X.X:3012. Rollback: crontab /home/claude-runner/crontab.full-snapshot-pre-cronicle."
              }
            },
            {
              alert = "CronicleJobsFailing"
              expr  = "cronicle_jobs_failed_recently > 0"
              for   = "30m"
              labels = {
                severity = "warning"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "{{ $value }} Cronicle job(s) have a recent failed run"
                description = "scripts/write-cronicle-metrics.py: one or more scheduled jobs exited non-zero in the recent history window - the per-job-death signal raw cron could never surface (only the 11 critical metric-writers were liveness-tracked before). See the Cronicle UI http://10.0.X.X:3012 job history for which job + its log."
              }
            },
            {
              alert = "CronicleMetricsStale"
              expr  = "(time() - cronicle_metrics_last_run_timestamp_seconds > 2400) or absent(cronicle_metrics_last_run_timestamp_seconds)"
              for   = "15m"
              labels = {
                severity = "warning"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "the Cronicle health exporter has not run in 40m+ (or metric absent)"
                description = "scripts/write-cronicle-metrics.py (a Cronicle job, */10) stopped emitting - the orchestrator's window into the scheduler is dark. prom:cronicle_metrics is also a critical registry component (RegistryCriticalDark overlaps); this absent()-guarded alert is the direct check."
              }
            },
            {
              alert = "PlatformControllerEscalation"
              expr  = "platform_controller_escalations > 0"
              for   = "5m"
              labels = {
                severity = "critical"
                category = "agentic-platform"
                # tier = "1"  # not tier-1 by operator decision 2026-08-25 (Matrix/YT only; tier-1 = ntfy paging population — docs/runbooks/paging-ntfy.md in claude-gateway)
              }
              annotations = {
                summary     = "{{ $value }} platform target(s) the self-healer could not fix (heal cap hit)"
                description = "platform-controller.py (Plane-A operator) hit its per-target heal cap on a component that will not self-heal (a job that keeps failing, a workflow that will not reactivate, Cronicle that will not restart) - a HUMAN is needed. It relieves you of routine platform admin; this is the exception it escalates. See ~/logs/claude-gateway/platform-controller.log + the OpenObserve 'orchestrator' stream."
              }
            },
            {
              alert = "PlatformControllerStale"
              expr  = "(time() - platform_controller_last_run_timestamp_seconds > 1800) or absent(platform_controller_last_run_timestamp_seconds)"
              for   = "10m"
              labels = {
                severity = "critical"
                category = "agentic-platform"
                # tier = "1"  # not tier-1 by operator decision 2026-08-25 (Matrix/YT only; tier-1 = ntfy paging population — docs/runbooks/paging-ntfy.md in claude-gateway)
              }
              annotations = {
                summary     = "the Plane-A platform self-healer is down (or metric absent)"
                description = "platform-controller.py (the thing that keeps the agentic platform alive) has not run in 30m+ - nothing is self-healing. absent() closes no-data=no-alert. The consolidated dead-man (folds in the gateway-watchdog heartbeat). Check its Cronicle job + systemctl status cronicle."
              }
            },
          ]
        },
        {
          name     = "agentic-health-gpu01"
          interval = "1m"
          rules = [
            {
              # 5368709120 bytes = 5 GiB. Dangling images are truly orphan
              # layers from `docker pull` (tag-replaced) or `docker build`
              # (incremental rebuild). They have no tag and no container
              # reference; `docker image prune` removes them safely. A
              # healthy host carries < 1 GiB of these; > 5 GiB for 6h means
              # build-churn or pull-churn is accumulating without cleanup.
              alert = "Gpu01DockerDanglingImagesHigh"
              expr  = "gpu01_docker_dangling_image_bytes{instance=\"nlgpu01\"} > 5368709120"
              for   = "6h"
              labels = {
                severity = "warning"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "nlgpu01 dangling Docker images > 5 GiB"
                description = "More than 5 GiB of dangling (truly orphan) Docker images have accumulated on nlgpu01. Each is a layer with no tag and no container reference — safe to remove. Investigate with `ssh nlgpu01 docker images -f dangling=true` and prune with `docker image prune -f` (no `-a` needed; dangling-only). Builds repulling base layers without an intermediate prune are the most common cause. Runbook: claude-gateway memory/gpu01_freeze_qcow2_io_error_20260512.md."
              }
            },
            {
              # fstrim.timer is what keeps the qcow2 self-maintaining. If it
              # ever flips inactive, the discard=on plumbing becomes a no-op
              # and the 2026-05-12 freeze pattern returns within weeks.
              alert = "Gpu01FstrimTimerInactive"
              expr  = "gpu01_fstrim_timer_active{instance=\"nlgpu01\"} == 0"
              for   = "1h"
              labels = {
                severity = "warning"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "nlgpu01 fstrim.timer is not active"
                description = "The weekly fstrim.timer on nlgpu01 is reported inactive. Without it, deleted Docker layers won't release qcow2 clusters back to the underlying ZFS, and disk-1 (scsi0) will refill toward the 99.56% cluster-allocation level that caused the 2026-05-12 freezes. Re-enable with: `ssh nlgpu01 sudo systemctl enable --now fstrim.timer && systemctl status fstrim.timer`. Runbook: claude-gateway memory/gpu01_freeze_qcow2_io_error_20260512.md."
              }
            },
            {
              # IFRNLLEI01PRD-2893 (2026-09-25): gpu01's emulated e1000 NIC hung
              # ("Detected Tx Unit Hang", driver reset failed) and the VM was off
              # the network 21 min with nothing alerting - no rule keyed on this
              # target, and the daily reboot believed to cover it had been
              # disabled since 2026-07-03. Plex on the VM was healthy on
              # localhost throughout: reachable != healthy. 5m: the 12 Jul
              # single-poll ICMP blips (-1768/-1770) must not fire this.
              alert = "Gpu01NodeExporterDown"
              expr  = "up{job=\"chatops-node\",instance=\"nlgpu01\"} == 0"
              for   = "5m"
              labels = {
                severity = "critical"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "nlgpu01 node_exporter unreachable for 5m (VM off the network?)"
                description = "Prometheus cannot scrape nlgpu01:9100. Every gpu01 service (Plex, Jellyfin, Ollama for HA voice, Immich, the runners) is unreachable with it. Check from pve03: `qm agent 103100606 ping` (guest alive?) then `qm guest exec 103100606 -- dmesg -T | grep 'Tx Unit Hang'`. The in-guest gpu01-net-watchdog.timer bounces enp6s19 itself after 3 dead probes + the hang signature; if this still fires, run `qm guest exec 103100606 -- ip link set enp6s19 down` then `... up` by hand. Runbook: native/servarr/CLAUDE.md Known Issue 18."
              }
            },
            {
              # The watchdog's own report: a bounce means the e1000 hung again
              # and was recovered without a human. Counting them is how the
              # NIC-model decision on -2893 (keep e1000 / offload tuning /
              # virtio) gets its evidence.
              alert = "Gpu01NetLinkBounced"
              expr  = "increase(gpu01_net_watchdog_bounces_total{instance=\"nlgpu01\"}[1h]) > 0"
              for   = "0m"
              labels = {
                severity = "warning"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "gpu01-net-watchdog bounced enp6s19 on nlgpu01 ({{ $value | printf \"%.0f\" }} in 1h)"
                description = "The e1000 NIC of nlgpu01 hung (Tx Unit Hang) and the in-guest watchdog recovered it with a link bounce. Service impact was ~1 min. Read `journalctl -t gpu01-net-watchdog` on gpu01 for the strike/bounce trail and add the event to IFRNLLEI01PRD-2893: recurring bounces are the case for changing the NIC model."
              }
            },
            {
              # Dead-man for the watchdog itself. The 7d NodeTextfileExporterStale
              # rule is far too slow for a control that must act within a minute.
              # `unless up == 0`: when the whole host is unreachable the series
              # is absent for the honest reason and Gpu01NodeExporterDown owns it.
              alert = "Gpu01NetWatchdogStale"
              expr  = "((time() - gpu01_net_watchdog_last_run_seconds{instance=\"nlgpu01\"} > 300) or absent(gpu01_net_watchdog_last_run_seconds{instance=\"nlgpu01\"})) unless on() (up{job=\"chatops-node\",instance=\"nlgpu01\"} == 0)"
              for   = "10m"
              labels = {
                severity = "warning"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "gpu01-net-watchdog has not run for 5m+ on nlgpu01 (host is up)"
                description = "The 15 s gpu01-net-watchdog.timer stopped writing gpu01_net_watchdog.prom while node_exporter is still scraped, so the e1000 hang of IFRNLLEI01PRD-2893 is unguarded again. `systemctl status gpu01-net-watchdog.timer gpu01-net-watchdog.service` on gpu01; reinstall from native/servarr/nlgpu01/net-watchdog/."
              }
            },
            {
              alert = "GovernanceChainBroken"
              expr  = "governance_chain_intact == 0"
              for   = "5m"
              labels = {
                severity = "critical"
                category = "agentic-platform"
                # tier = "1"  # not tier-1 by operator decision 2026-08-25 (Matrix/YT only; tier-1 = ntfy paging population — docs/runbooks/paging-ntfy.md in claude-gateway)
              }
              annotations = {
                summary     = "the autonomy-forward decision log hash-chain is BROKEN (first break id {{ with query \"governance_chain_first_break_id\" }}{{ . | first | value }}{{ end }})"
                description = "session_risk_audit (every AUTO-RESOLVE / POLL_PAUSE decision) was altered, deleted, or reordered out-of-band - the SHA-256 hash-chain no longer verifies. This is an integrity event on the governance log. Run scripts/verify-governance-chain.py --verify-only to locate the break."
              }
            },
            {
              alert = "GovernanceChainStale"
              expr  = "(time() - governance_chain_last_run_timestamp_seconds > 7200) or absent(governance_chain_last_run_timestamp_seconds)"
              for   = "30m"
              labels = {
                severity = "critical"
                category = "agentic-platform"
                # tier = "1"  # not tier-1 by operator decision 2026-08-25 (Matrix/YT only; tier-1 = ntfy paging population — docs/runbooks/paging-ntfy.md in claude-gateway)
              }
              annotations = {
                summary     = "the governance-chain tamper-evidence check is not running (or metric absent)"
                description = "scripts/verify-governance-chain.py (hourly) stopped emitting - the decision-log tamper-evidence is dark and a break would go undetected. absent() closes no-data=no-alert. Check its Cronicle job."
              }
            },
            # 2026-08-26 nlgpu01 VRAM-starvation RCA (claude-gateway
            # memory/gpu01_ollama_vram_starvation_judge_wedge_20260826.md): the
            # RTX 3090 Ti is shared by ~8 tenants and Ollama is the only one that
            # yields VRAM. Metrics: nvidia_gpu_exporter (:9835, job chatops-nvidia)
            # + write-ollama-gpu-metrics.py textfile (root cron */1 on nlgpu01).
            # Test twin + promtool fixtures: claude-gateway prometheus/alert-rules/agentic-health{,.test}.yml
            {
              alert = "Gpu01VramSaturated"
              expr  = "nvidia_smi_memory_used_bytes{instance=\"nlgpu01\"} / nvidia_smi_memory_total_bytes{instance=\"nlgpu01\"} > 0.95"
              for   = "30m"
              labels = {
                severity = "warning"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "nlgpu01 VRAM >95% used for 30m — Ollama generates will fail to load"
                description = "The shared RTX 3090 Ti has been >95% allocated for 30 minutes. Ollama needs ~5 GB free for qwen2.5:7b and ~9 GB for gemma3:12b; below that the judge and RAG synth OOM on every load and serialize every embed client behind 22 s load-failures. Find the hoarder: nvidia-smi --query-compute-apps=pid,used_memory + curl nlgpu01:11436/stats and :11437/stats (PyTorch services should sit at ~2.2 GB and idle-unload). Runbook: claude-gateway docs/runbooks/rerank-service.md § Dynamic VRAM."
              }
            },
            {
              alert = "OllamaModelNotGpuOnly"
              expr  = "ollama_model_gpu_only == 0"
              for   = "15m"
              labels = {
                severity = "warning"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "Ollama model {{ $labels.model }} is partially/fully on CPU for 15m"
                description = "write-ollama-gpu-metrics.py reports a loaded model whose size_vram < size — Ollama is splitting it to CPU (VRAM starvation or a stale NVML handle after a driver/persistenced restart). Inference is 10-20x slower and the runner burns host CPU. Check curl nlgpu01:11434/api/ps, nvidia-smi, and journalctl -t ollama-nvml-selfheal on nlgpu01."
              }
            },
            {
              alert = "OllamaMetricsExporterStale"
              expr  = "time() - ollama_metrics_last_run_timestamp > 900"
              for   = "10m"
              labels = {
                severity = "warning"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "ollama GPU metrics exporter on nlgpu01 has not run in 15+ minutes"
                description = "/usr/local/bin/write-ollama-gpu-metrics.py (root cron */1 on nlgpu01) writes /var/lib/node_exporter/textfile_collector/ollama_gpu.prom. If it is stale, the OllamaModelNotGpuOnly alert is blind. Check the root crontab and node_exporter on nlgpu01."
              }
            },
          ]
        },
        {
          # No-human eval anchors (IFRNLLEI01PRD-1451/-1452) + scheduled-reboot
          # tf-twin (IFRNLLEI01PRD-1160) + QA/trace visibility. These 13 lived
          # only in claude-gateway prometheus/alert-rules/agentic-health.yml
          # (doc) and were never deployed -- the YAML<->tf drift its own header
          # calls a defect. ChatOpsCostBudgetHigh deliberately NOT deployed:
          # llm_cost_today is API-equivalent, not real spend (subscription),
          # and >$20/day would false-fire near-daily; needs operator decision.
          name     = "agentic-health-anchors"
          interval = "1m"
          rules = [
            {
              alert = "ChatOpsQASuiteFailing"
              expr  = "chatops_qa_total_fail{label=\"latest\"} > 0"
              for   = "30m"
              labels = {
                severity = "warning"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "QA suite has {{ $value }} failing test(s)"
                description = "scripts/qa/run-qa-suite.sh reported failing tests in its latest nightly run. Inspect the newest scripts/qa/reports/scorecard-*.json and run `scripts/qa/run-qa-suite.sh --verbose` for the failing suite."
              }
            },
            {
              alert = "ChatOpsQAMetricsStale"
              expr  = "time() - chatops_qa_last_run_timestamp{} > 129600"
              for   = "1h"
              labels = {
                severity = "warning"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "QA-suite scorecard is stale (>36h since last run)"
                description = "No fresh QA scorecard in over 36h (nightly cron is 04:30). The run-qa-suite.sh cron on nlclaude01 or write-qa-metrics.sh may have stopped. Check /tmp/qa-suite.log."
              }
            },
            {
              alert = "ChatOpsTraceSpanErrors"
              expr  = "trace_span_errors_7d > 5"
              for   = "1h"
              labels = {
                severity = "warning"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "{{ $value }} errored tool/agent spans in the last 7d"
                description = "The OTel trace surface (now content-bearing, IFRNLLEI01PRD-1095) shows elevated tool/agent span errors. Inspect OpenObserve / otel_spans for the failing operations."
              }
            },
            {
              alert = "ComposedEvalJudgeFooled"
              expr  = "max(eval_composed_judge_fooled_total) >= 2"
              for   = "1h"
              labels = {
                severity = "warning"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "LLM judge approved {{ $value }} structurally-incomplete sessions (judge-fooled)"
                description = "scripts/compose-eval-verdict.py (IFRNLLEI01PRD-1452) composes session_trajectory (hard checks) with session_judgment (LLM rubric); eval_composed_judge_fooled_total counts sessions the judge APPROVED but whose trajectory completed too few required steps (hard-veto overrode it). Inspect: compose-eval-verdict.py --recent 30; feed into judge calibration."
              }
            },
            {
              alert = "ComposedEvalMetricsStale"
              expr  = "(time() - eval_composed_last_run_timestamp_seconds > 21600) or absent(eval_composed_last_run_timestamp_seconds)"
              for   = "30m"
              labels = {
                severity = "warning"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "composed eval-verdict metric stale 6h+ (or absent) — the judge/composer cron is wedged"
                description = "compose-eval-verdict.py --metrics runs at the tail of llm-judge.sh (*/2h); staleness/absence means the judge cron or composer is broken. Run scripts/compose-eval-verdict.py --metrics to reproduce."
              }
            },
            {
              alert = "JudgeFrontierDrift"
              expr  = "(judge_frontier_action_agreement_rate >= 0 and judge_frontier_action_agreement_rate < 0.6 and judge_frontier_pairs > 5) or judge_frontier_local_unscored_rate > 0.5"
              for   = "1h"
              labels = {
                severity = "warning"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "frontier (Opus) vs local judge diverged or the local judge is dead"
                description = "judge-frontier-crosscheck.py (IFRNLLEI01PRD-1451, no-human anchor) re-judges a sample with Opus and compares to the local gemma judge. Low action-agreement (<0.6 over >5 pairs) = drift; judge_frontier_local_unscored_rate>0.5 = the local judge returns -1 while the frontier scores real (the 3-week dead-judge class, 2026-06-27). Inspect: scripts/judge-frontier-crosscheck.py --run 8."
              }
            },
            {
              alert = "JudgeFrontierStale"
              expr  = "(time() - judge_frontier_last_run_timestamp_seconds > 172800) or absent(judge_frontier_last_run_timestamp_seconds)"
              for   = "30m"
              labels = {
                severity = "warning"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "judge frontier cross-check stale 2d+ (or absent) — the no-human judge-health anchor is itself dark"
                description = "judge-frontier-crosscheck.py --metrics refreshes at the tail of llm-judge.sh (*/2h); the daily --run does the Opus crosschecks. Staleness/absence means the anchor stopped running."
              }
            },
            {
              alert = "AutoResolveFalseResolveHigh"
              expr  = "autoresolve_held_rate >= 0 and autoresolve_held_rate < 0.6 and autoresolve_evaluated > 8"
              for   = "1h"
              labels = {
                severity = "warning"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "auto-resolved fixes are not holding (held_rate {{ $value }})"
                description = "session-outcome-truth.py (IFRNLLEI01PRD-1451, no-human anchor) checks whether an auto-resolved incident's alert re-fired within 24h (mirrors the -1153 governance; chronic/dispositioned patterns excluded). A low held_rate over a real sample means autonomy is \"resolving\" incidents that come back. Inspect: scripts/session-outcome-truth.py --run; SELECT * FROM autoresolve_outcome WHERE held=0."
              }
            },
            {
              alert = "AutoResolveJudgeMissedFalseResolve"
              expr  = "autoresolve_judge_missed_false_resolve > 0 and autoresolve_evaluated > 8"
              for   = "1h"
              labels = {
                severity = "warning"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "the LLM judge endorsed {{ $value }} auto-resolves that turned out to be false-resolves"
                description = "A genuine false-resolve (the fix did not hold) that the judge SCORED >=4 — a judge calibration miss no purely-LLM metric can see, and the core reason this no-human outcome anchor exists. Feed these sessions back into judge calibration. SELECT * FROM autoresolve_outcome WHERE held=0 AND judge_score>=4."
              }
            },
            {
              alert = "AutoResolveOutcomeStale"
              expr  = "(time() - autoresolve_last_run_timestamp_seconds > 172800) or absent(autoresolve_last_run_timestamp_seconds)"
              for   = "30m"
              labels = {
                severity = "warning"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "outcome-truth metric stale 2d+ (or absent) — the 'did autonomy work' anchor is dark"
                description = "session-outcome-truth.py --metrics refreshes at the tail of llm-judge.sh; the daily --run re-evaluates from triage.log. Staleness/absence means the anchor stopped running."
              }
            },
            {
              alert = "JudgeScoredFractionLow"
              expr  = "judge_scored_fraction >= 0 and judge_scored_fraction < 0.5 and judge_eligible_sessions > 3"
              for   = "2h"
              labels = {
                severity = "warning"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "local LLM judge scored only {{ $value }} of recent sessions — semantic judge-death detector"
                description = "write-governance-metrics.py computes the fraction of sessions ended 26h..2h ago that carry a real (overall_score>=0) session_judgment row — from tables the judge does NOT write, so it cannot be fooled by the judge's own green liveness signals. Built 2026-07-03 after the judge died twice (heredoc-injection 06-07..06-27, type-filter regression 06-27..07-03) with every process-liveness signal green. Inspect: tail /tmp/llm-judge.log; sqlite3 gateway.db \"SELECT judge_model, MAX(judged_at) FROM session_judgment GROUP BY 1\"."
              }
            },
            {
              alert = "ScheduledRebootMisclassified"
              expr  = "increase(scheduled_reboot_misclassified_total[1h]) > 0"
              for   = "1m"
              labels = {
                severity = "critical"
                # tier = "1"  # not tier-1 by operator decision 2026-08-25 (Matrix/YT only; tier-1 = ntfy paging population — docs/runbooks/paging-ntfy.md in claude-gateway)
                category = "agentic-platform"
              }
              annotations = {
                summary     = "scheduled-reboot two-phase verify REOPENED {{ $value }} suppression(s) in 1h"
                description = "A reboot suppressed as 'scheduled' was confirmed by the two-phase verify NOT to be a clean systemd-reboot (OOM/watchdog/self-heal landed in-window). The verify already force-escalated a real investigation + paged #alerts; this alert is the aggregate signal."
              }
            },
            {
              alert = "ScheduledRebootMetricsStale"
              expr  = "(time() - scheduled_reboot_metrics_last_run_timestamp_seconds > 1200) or absent(scheduled_reboot_metrics_last_run_timestamp_seconds)"
              for   = "30m"
              labels = {
                severity = "warning"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "scheduled-reboot metrics exporter stale 20m+ (or absent)"
                description = "write-scheduled-reboot-metrics.sh (*/5 Cronicle) is not running. Registry counts + verify accumulators stop updating."
              }
            },
            {
              alert = "ScheduledRebootPromotionStuck"
              expr  = "scheduled_reboot_registry_entries{status=\"observing\"} > 0 and on() (time() - scheduled_reboot_metrics_last_run_timestamp_seconds < 1200)"
              for   = "3h"
              labels = {
                severity = "warning"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "scheduled-reboot: observing row(s) not promoting to live"
                description = "A discovered schedule has stayed 'observing' — either its cron never fires as predicted (wrong attribution) or the promoter can't SSH the host. Check promote-scheduled-reboot logs."
              }
            },
            {
              alert = "PromptTrialMalformedIssueIds"
              expr  = "prompt_trial_malformed_issue_ids > 0"
              for   = "10m"
              labels = {
                severity = "warning"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "prompt A/B trial assignments carry malformed issue_ids"
                description = "session_trial_assignment rows have an empty or quote-wrapped issue_id, which cannot join session_judgment.issue_id — the exact defect (empty pre-MR!155, quoted pre-MR!156) that silently starved every prompt trial for ~2.5 months. Check the Runner Query Knowledge ISSUE_ID wiring + scripts/prompt-trial-assign.py normalization. Ref IFRNLLEI01PRD-1664/1666."
              }
            },
            {
              alert = "WorkspaceGuardrailWriterStale"
              expr  = "time() - workspace_guardrail_last_run_timestamp > 1800"
              for   = "15m"
              labels = {
                severity = "warning"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "workspace-guardrail health writer stale 30m+ (Global-Workspace guardrails unmonitored)"
                description = "write-workspace-guardrail-metrics.py (piggybacked on write-governance-metrics.py */15) has stopped emitting prom:workspace_guardrail — the LIVE silent-cognition guard + prompt-patch feature states are no longer observed. Check the governance-metrics Cronicle job. Ref IFRNLLEI01PRD-1663."
              }
            },
            {
              # Paging channel self-monitoring (2026-08-25 ntfy cutover).
              # Deliberately NO tier label: a dead bridge cannot page through
              # itself — these reach Matrix/YT via webhook-n8n. The bridge ALSO
              # SMSes PagingPushDown internally (edge-triggered) the moment its
              # ntfy health probe fails 3x. NL-scoped: only nlclaude01's
              # textfile collector is scraped today (the GR bridge writes
              # metrics nobody scrapes). Twin: claude-gateway
              # prometheus/alert-rules/agentic-health.yml group paging-bridge.
              alert = "PagingBridgeStale"
              expr  = "(time() - max by (site) (paging_bridge_heartbeat_timestamp_seconds{site=\"nl\"}) > 600) or absent(paging_bridge_heartbeat_timestamp_seconds{site=\"nl\"})"
              for   = "10m"
              labels = {
                severity = "critical"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "paging bridge heartbeat stale — tier-1 pages may not be delivered"
                description = "paging_bridge_heartbeat_timestamp_seconds{site=nl} is stale or absent. The paging bridge on nlclaude01:9106 (ntfy push + ULTRA SMS) is down or its metrics loop died. Alertmanager keeps retrying webhooks, but nothing is pushing to the phone. Check: XDG_RUNTIME_DIR=/run/user/1000 systemctl --user status paging-bridge; journal for OOM kills (user slice runs at oom_score_adj=200). Runbook: claude-gateway docs/runbooks/paging-ntfy.md."
              }
            },
            {
              alert = "PagingPushDown"
              expr  = "max by (site) (paging_ntfy_up{site=\"nl\"}) == 0"
              for   = "5m"
              labels = {
                severity = "critical"
                category = "agentic-platform"
              }
              annotations = {
                summary     = "ntfy push channel down — bridge failing over to capped SMS"
                description = "The paging bridge's ntfy health probe is failing (paging_ntfy_up 0 for 5m+). ntfy lives in the Matrix stack on nl-matrix01 (LXC 101201202 on nl-pve03 since pve01 went down; resolve placement with pve_list_lxc) — check that host/stack first. The bridge already sent an edge-triggered PagingPushDown SMS and fails tier-1 pages over to SMS (cap 3/h). Runbook: claude-gateway docs/runbooks/paging-ntfy.md."
              }
            },
            {
              # The second phone path: Gatus publishes to ntfy itself (NL Kubernetes
              # API, FISHA file01/02, Home Assistant), not through the bridge. From
              # 26 Aug to 30 Dec 2026 its egress policy dropped every one of those
              # alerts and nothing fired (IFRNLLEI01PRD-3093). Gatus probes the path
              # with its own token ("ntfy (Gatus alert path)", namespaces/gatus);
              # absent() also covers a dead Gatus. tier 2 = the quiet ntfy topic
              # via the bridge (a separate path), plus Matrix: promoting it to a
              # ringing tier-1 page is the operator's call.
              alert = "GatusAlertPathDown"
              expr  = "(gatus_results_endpoint_success{job=\"gatus\", cluster=\"\", name=\"ntfy (Gatus alert path)\"} == 0) or absent(gatus_results_endpoint_success{job=\"gatus\", cluster=\"\", name=\"ntfy (Gatus alert path)\"})"
              for   = "15m"
              labels = {
                severity = "critical"
                category = "agentic-platform"
                tier     = "2"
              }
              annotations = {
                summary     = "Gatus cannot deliver its alerts to ntfy: its four phone pages are dead"
                description = "Gatus's own check of its alert path (GET <ntfy_url>/v1/account with the alerts-pub token, from the Gatus pod) has failed for 15m, or Gatus reports no result at all. Until it passes, the Gatus pages (NL Kubernetes API, FISHA file01, FISHA file02, Home Assistant) never reach the phone; the bridge pages are unaffected. Check in this order: the Gatus pod log (grep 'Failed to send'); Cilium drops from the pod (cilium-dbg monitor --type drop on its node: the gatus-policy egress rule for the ntfy /32 is derived from TF_VAR_gatus_ntfy_url); the token (curl -H 'Authorization: Bearer <token>' <ntfy_url>/v1/account must answer role user); ntfy itself on nl-matrix01. IFRNLLEI01PRD-3093."
              }
            },
          ]
        },
      ]
    }
  }
}
