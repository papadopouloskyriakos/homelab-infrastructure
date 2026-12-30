# =============================================================================
# NL site values — terraform.tfvars
# The mirror-diff asserts this file and GR's carry the SAME KEY SET;
# only the values differ. Secrets stay in the Atlantis TF_VAR_* env
# (k8s_*, openbao_ca_cert, gitlab_agent_k8s_token, argocd_matrix_token,
# gatus_ntfy_*, nl-nas01_csi_username/password) — do NOT add them
# here: tfvars values OVERRIDE env vars.
# =============================================================================

# --- site identity ---
site             = "nl"
site_code        = "nl"
remote_site_code = "gr"
node_region      = "nl-lei"
repository_label = "infrastructure-nl-production"

# --- node failure domains (node-zones.tf) ---
# Empty = this site's failure-domain topology has not been surveyed, so no node
# carries topology.kubernetes.io/zone and kube-scheduler treats the whole
# cluster as ONE zone: every topology spread constraint in it is a no-op. That
# is a gap to close, not a setting. See variables.tf and k8s/node-zones.tf.
node_zones      = {}
node_zone_basis = ""

# --- cluster identity ---
cluster_name = "nlcl01k8s"
cluster_id   = 1
k8s_api_host = "api-k8s.example.net"
pod_cidr     = "10.0.0.0/16"

# --- clustermesh (remote = GR) ---
clustermesh_enabled             = true
clustermesh_remote_cluster_name = "grcl01k8s"
clustermesh_remote_endpoint     = "10.0.X.X:2379"

# --- cilium BGP / MTU ---
cilium_bgp_enabled     = true
cilium_mtu             = 1350
cilium_max_unavailable = 3 # ctrl02 + node01 are off with pve01; back to null when they return
cilium_lb_pool_start   = "10.0.X.X"
cilium_lb_pool_stop    = "10.0.X.X"
cilium_peer_address    = "10.0.X.X"

# --- NFS ---
nfs_enabled       = true
nfs_server        = "10.0.X.X"
nfs_path          = "/volume1/k8s"
archive_on_delete = false # live SC parameter (immutable)

# --- storage classes (Synology CSI — see site-storage.tf) ---
storage_class_retain       = "synology-csi-nl-nas01-iscsi-retain"
storage_class_delete       = "synology-csi-nl-nas01-iscsi-delete"
prometheus_storage_class   = "synology-csi-nl-nas01-iscsi-delete"
alertmanager_storage_class = "synology-csi-nl-nas01-iscsi-delete"
thanos_storage_class       = "synology-csi-nl-nas01-iscsi-delete"
loki_storage_class         = "synology-csi-nl-nas01-iscsi-delete"

# --- external-secrets / cert-manager role gates ---
eso_auth_mount_path = "kubernetes"
acme_issuer_enabled = true # NL is the ACME-issuing site
install_crds        = false

# --- gitlab agent ---
gitlab_agent_name  = "k8s-agent"
gitlab_kas_address = "wss://gitlab.example.net/-/kubernetes-agent/"

# --- PDBs ---
metrics_server_selector = {
  "app.kubernetes.io/name" = "metrics-server"
}

# --- service hostnames ---
hubble_hostname           = "nl-hubble.example.net"
dashboard_hostname        = "nl-k8s.example.net"
argocd_hostname           = "argocd.example.net"
awx_hostname              = "awx.example.net"
prometheus_hostname       = "nl-prometheus.example.net"
prometheus_query_url      = "" # https://<prometheus_hostname>
grafana_hostname          = "grafana.example.net"
goldpinger_hostname       = "goldpinger.example.net"
thanos_query_hostname     = "nl-thanos.example.net"
seaweedfs_master_hostname = "nl-seaweedfs.example.net"
s3_hostname               = "nl-s3.example.net"
gatus_hostname            = "nl-gatus.example.net"

# --- alerting / webhooks ---
alert_webhook_url      = "https://n8n.example.net/webhook/prometheus-alert"
paging_bridge_url      = "http://10.0.X.X:9106/alert"
tg_webhook_url         = "https://territory-grounder.example.net/api/v1/ingest/prometheus-alertmanager"
wal_healer_webhook_url = "" # not wired on NL

# --- scrape targets (NL Prometheus scrapes the whole estate) ---
estate_scrape_enabled = true
bgpalerter_enabled    = true
asa_snmp_enabled      = true
snmp_asa_target       = "10.0.X.X"
snmp_asa_device       = "nlfw01"
etcd_endpoints        = ["10.0.X.X", "10.0.X.X", "10.0.X.X"]
frr_route_reflector_targets = [
  "10.0.X.X:9342", # NL-FRR01 (DMZ)
  "10.0.X.X:9342", # NL-FRR02 (DMZ)
  "10.0.X.X:9342",  # GR-FRR01 (DMZ)
  "10.0.X.X:9342",  # GR-FRR02 (DMZ)
]
frr_edge_targets = [
  "10.255.2.11:9342", # CH Edge
  "10.255.3.11:9342", # NO Edge
  "10.255.6.11:9342", # TX Edge
]
ipsec_edge_targets = [
  "10.255.2.11:9536", # CH Edge
  "10.255.3.11:9536", # NO Edge
  "10.255.6.11:9536", # TX Edge
]

# --- thanos cross-site identity (remote = GR) ---
thanos_bucket_name             = "thanos-nl"
thanos_remote_enabled          = true
thanos_remote_store_endpoint   = "dnssrv+_grpc._tcp.thanos-store-gr.monitoring.svc.cluster.local"
thanos_remote_sidecar_endpoint = "dnssrv+_grpc._tcp.thanos-sidecar-gr.monitoring.svc.cluster.local"

# --- monitoring storage sizes (immutable live StatefulSet templates) ---
alertmanager_storage_size     = "10Gi"
thanos_store_storage_size     = "20Gi"
thanos_compactor_storage_size = "100Gi" # 50 -> 100 2026-09-15: the compactor halted 13 Sep on ENOSPC of its own PV and retention stopped (IFRNLLEI01PRD-2850)
# NL: dedicated Synology CSI volumes - unchanged, these are the historical defaults.
thanos_retention_raw      = "7d" # 14d -> 7d 2026-09-15 (IFRNLLEI01PRD-2850, owner decision): 434 GB logical and the store at 95%; 5m keeps 120d, 1h 365d
thanos_retention_5m       = "120d"
thanos_retention_1h       = "365d"
loki_retention_days       = 14   # 30 -> 14 2026-09-15 (IFRNLLEI01PRD-2850, owner decision)
thanos_delete_delay       = "2h" # 48h -> 2h 2026-09-10 (IFRNLLEI01PRD-2831): 84 expired blocks were waiting 48h to be deleted while the compactor wrote new ones, eating the vacuum's reclaim on a 96%-full S3; NO already runs 2h
thanos_compactor_replicas = 1    # 0 -> 1 2026-09-21 (IFRNLLEI01PRD-2850): the 09-15 park was never undone and nl-s3 filled again in six days; ThanosCompactorNotRunning now pages on a park longer than 12h

# --- prometheus remote-write (IFRNLLEI01PRD-2403 hub/satellite) ---
prometheus_remote_write_url = "" # NL is a hub, not a satellite
# DELIBERATE NL live change: arm the receiver so notrf01 can remote_write
# into NL's Prometheus (the one intended plan delta of the Phase-3 prep).
prometheus_remote_write_receiver_enabled = true

# --- logging ---
loki_s3_bucket        = "loki"
promtail_syslog_lb_ip = "10.0.X.X"

# --- seaweedfs ---
seaweedfs_volume_storage_size    = "1000Gi"
seaweedfs_volume_compaction_mbps = 200  # 50 -> 200 2026-09-15: vacuum reclaimed 2 GiB per 10 min against 120 GiB of garbage (IFRNLLEI01PRD-2850)
seaweedfs_volume_size_limit_mb   = 8000 # chart default 1000 made 1.8 TiB into 2778 volumes; new volumes seal at 8 GB (IFRNLLEI01PRD-2850)
seaweedfs_volume_max_volumes     = 1800 # 1400 -> 1800 2026-09-15: 22 slots left of 2800 (IFRNLLEI01PRD-2850); minFreeSpacePercent stays the disk guard
# Floor history: 5 -> 3 -> 2 on 2026-09-10 (IFRNLLEI01PRD-2831) and 2 -> 1 -> 0.5 on 2026-09-21
# (IFRNLLEI01PRD-2850), each time so writes and vacuum could resume on a full store; back to 5 the
# evening of 09-21 at ~20 % free. 5 % (~53 GB) is the standing reserve: it must exceed one full
# 8 GB volume + idx so compaction always has room (an explicit -volumeId vacuum digs out even
# below it). A value below 5 is an emergency override and must carry an expiry (plan Phase 7).
seaweedfs_volume_min_free_space_percent = 5 # module off since 2026-09-25 (seaweedfs_enabled = false); back at the 5 % reserve so the tfvars lint has nothing to register
# Staged 4.44 rollout (IFRNLLEI01PRD-2605): NO first, then NL, then GR.
seaweedfs_enabled       = false # RETIRED 2026-09-25 (IFRNLLEI01PRD-2887 Plan A): the store, its LUNs and the SeaweedFS alerts/checks are gone; every consumer uses the crypt gateway
cnpg_clusters_expected  = false # CNPG operator + janitor stay, but no clusters since the filer-meta ones left with SeaweedFS (2026-09-25): CnpgMetricsMissing would be permanent
seaweedfs_chart_version = "4.44.0"
seaweedfs_image_version = "4.44"
# Filer metadata store (IFRNLLEI01PRD-2605): flip to "postgres2" at this
# site's cutover, AFTER filer_meta_db_enabled has applied and the CNPG
# cluster is healthy. Barman goes CROSS-SITE (never into the S3 it serves).
seaweedfs_filer_store                = "postgres2"
seaweedfs_filer_meta_db_enabled      = true
seaweedfs_filer_meta_backup_endpoint = "http://backup-gateway.backup-gateway.svc.cluster.local:8080" # crypt gateway -> Hetzner since 2026-09-23 (IFRNLLEI01PRD-2850); was the other site's SeaweedFS
seaweedfs_filer_meta_backup_bucket   = "filer-meta-nl"
seaweedfs_canary_s3_endpoint         = "https://nl-s3.example.net"
enable_cross_site_replication        = true # NL runs the single bidirectional filer.sync
# Stale-checkpoint recovery floors (2026-05-05 incident) — see the flag-semantics
# comment block on the seaweedfs module call in main.tf.
filer_sync_a_from_ts_ms = 1787516819348 # 2605 cutover floor (store re-init resets change-log offsets)
filer_sync_b_from_ts_ms = 1787516819348 # 2605 cutover floor

# --- argocd ---
argocd_server_replicas       = 2
argocd_repo_server_replicas  = 2
argocd_notifications_enabled = true
argocd_notification_prefix   = "[ArgoCD]"
argocd_repo_credentials = {
  "gitlab-repo-creds" = {
    openbao_path = "k8s/argocd/gitlab-repo-creds"
  }
}

# --- awx ---
awx_enabled                  = true
cnpg_enabled                 = true
cnpg_service_monitor_enabled = true
awx_projects_nfs_subpath     = "projects" # asymmetric by history — live NFS dir name
awx_pg_dump_prefix           = ""         # bucket root; GR uses its own directory
awx_ingress_enabled          = false      # NL reaches AWX via NodePort/NPM
awx_postgres_storage_class   = "synology-csi-nl-nas01-iscsi-retain"
# Static/imported postgres PV (CSI migration 2024-11-27) — pins the claim
# to the existing Synology-CSI PV. Empty on GR (operator provisions).
awx_postgres_volume_name = "pvc-096c2a77-83f8-4472-9c6a-d05354db188b"

# --- gatus ---
site_name                    = "Netherlands"
timezone                     = "Europe/Amsterdam"
expected_frr_bgp_sessions    = 35
expected_cilium_bgp_sessions = 4
expected_ipsec_tunnels       = 70          # 72 mesh legs (3 VPS + notrf01dmz01-06, 8 each); tolerate 2 like the old 16-of-18
gatus_tls_secret_name        = "gatus-tls" # NL issues its own ACME cert

# --- openebs localpv (notrf01 site-storage module — unused at NL, key-set parity) ---
openebs_localpv_chart_version = "4.5.1"
openebs_localpv_base_path     = "/var/openebs/local"

# --- credentials kept in tfvars (private repo — intentional) ---
snmp_community = "xK9mQ2vL8nR4pT6w"

# Gatus alerting webhook — disabled 2026-04-28 after fourth pipeline storm in 5 weeks.
# Empty token gates the entire alerting block + per-endpoint alerts entries off
# (see namespaces/gatus/main.tf). Status page now relies on the 5-min schedule
# plus client-side /api/mesh-stats and /api/service-health polling. See
# kyriakos/AUDIT-2026-04-28.md for the post-mortem.

# Basic-auth for the Gatus Edge HAProxy stats checks
haproxy_stats_auth = "YWRtaW46REDACTED"

# -----------------------------------------------------------------------------
# Gatus -> Twilio SMS (IFRNLLEI01PRD-802 replacement for the disabled GitLab
# pipeline path).
#
# Variable values come from TF_VAR_gatus_ntfy_* env vars on the Atlantis
# runner (loaded via env_file: /srv/atlantis/ntfy.env). They are NOT set
# here because tfvars OVERRIDE env vars (precedence: tfvars > TF_VAR_* env).
# Default values in variables.tf are empty strings; with no tfvars override,
# env vars apply, locals.ntfy_enabled = true, gatus-ntfy Secret is
# created, and Gatus's custom alerting provider routes to Twilio.
# -----------------------------------------------------------------------------

# --- primary PVC sizes (explicit = the historical defaults; keys exist for the
# --- 3-way tfvars key-set parity with the small-disk notrf01 site, YT-2403) ---
prometheus_storage_size = "200Gi"
grafana_storage_size    = "20Gi"
loki_storage_size       = "100Gi"

# --- cilium device overrides (loopback-node-IP sites only; "" = auto) ---
cilium_devices               = ""
cilium_direct_routing_device = ""

# --- LB-IPAM (assignment) + SPIRE storage (3-way parity keys) ---
cilium_lb_ipam_enabled = true
spire_storage_class    = "nfs-client"

# --- grafana storage/replicas + node-exporter port (3-way parity; NL keeps defaults) ---
grafana_storage_class = "nfs-client"
grafana_replicas      = 2
node_exporter_port    = 9100

ingress_csp_header  = "default-src 'self'; script-src 'self' 'unsafe-inline' 'unsafe-eval'; style-src 'self' 'unsafe-inline'; img-src 'self' data: https:; font-src 'self' data:; connect-src 'self' wss:; frame-ancestors 'self' https://matrix.example.net vector://vector; base-uri 'self'; form-action 'self';"
snmp_syno_target    = "10.0.X.X"
snmp_syno_community = "REDACTED"

# This site's PVE hosts (native pve-exporter :9221 + node_exporter :9100) —
# per-site scraping since 2026-08-26 (was: NL estate job for all 5 hosts).
pve_hosts = [
  { instance = "nl-pve01", ip = "10.0.X.X" },
  { instance = "nl-pve03", ip = "10.0.X.X" },
  { instance = "nlpve04", ip = "10.0.X.X" },
]

# --- seaweedfs reclaim + storage-pinning (site values, 2026-09-20) ---
seaweedfs_vacuum_garbage_threshold = "0.10" # measured: 142/1558 volumes already clear it
# Below-standard settings must be registered here with an end date (lint + TemporaryOverrideExpired).
temporary_overrides = {} # the seaweedfs floor override ended with the store (2026-09-25)

seaweedfs_bucket_quotas_mb = { # bulkhead, 2026-09-21 (IFRNLLEI01PRD-2850); both excluded from filer.sync
  "thanos-nl" = 409600         # 400 GiB: 232 GB live at the time, raw 7d + 5m 120d + 1h 365d, + compaction burst
  "loki"      = 153600         # 150 GiB: 64 GB live, 14 d retention now actually running
}
seaweedfs_vacuum_schedule        = "17 * * * *" # hourly seaweedfs-reconciler (IFRNLLEI01PRD-2850)
seaweedfs_tolerate_disk_pressure = false        # network-attached iSCSI: pods reschedule

# --- log-based alerting + node floor (site values, 2026-09-20) ---
loki_ruler_enabled            = true  # NL is the estate alerting hub; had none before
node_root_floor_alert_enabled = false # gpu01 already at 19.8% free: 0.22 would fire at birth
node_root_floor_threshold     = "0.22"

# --- ingress WAF + internal CA (site values, 2026-09-20) ---
modsecurity_rule_engine = "DetectionOnly" # backend-only ingress; ModSecurity already truncated a 2 GB restore here
modsecurity_extra_rules = ""
internal_ca_enabled     = false # no meshsat-hub NATS consumer

# --- kyverno admission policy (site values, 2026-09-20) ---
kyverno_enabled               = true  # AUDIT-ONLY here
kyverno_verify_images_enabled = false # cosign policy is notrf01-only (Enforce)

# --- backup gateway: rclone crypt -> Hetzner Object Storage fsn1 (site values, 2026-09-23, IFRNLLEI01PRD-2850) ---
backup_gateway_enabled            = true # NL hub: velero/thanos/loki/filer-meta consumers
backup_gateway_replicas           = 2
backup_gateway_allowed_namespaces = ["velero", "monitoring", "logging", "awx"] # awx: nightly pg_dump via the gateway since 2026-09-25 (IFRNLLEI01PRD-2887)
backup_gateway_allow_host_ingress = false                                      # no host-level consumer on NL

# --- off-estate object storage cut-over (site values, 2026-09-23, IFRNLLEI01PRD-2850) ---
thanos_s3_endpoint                        = "backup-gateway.backup-gateway.svc.cluster.local:8080" # was seaweedfs-s3:8333; history NOT copied (3-week hole already, dashboards only)
thanos_s3_secret_path                     = "k8s/backup-gateway/auth"
loki_s3_endpoint                          = "backup-gateway.backup-gateway.svc.cluster.local:8080" # `s3` store = gateway from the cut-over day
loki_s3_secret_path                       = "k8s/backup-gateway/auth"
loki_s3_secret_access_key_property        = "access_key"
loki_s3_secret_secret_key_property        = "secret_key"
loki_s3_legacy_endpoint                   = "backup-gateway.backup-gateway.svc.cluster.local:8080" # `legacy` store repointed at the gateway 2026-09-25 (operator: pre-cut-over chunks on SeaweedFS not needed); the first schema period is never removed
loki_s3_legacy_secret_path                = "k8s/backup-gateway/auth"
loki_s3_legacy_secret_access_key_property = "access_key"
loki_s3_legacy_secret_secret_key_property = "secret_key"
loki_s3_cutover_date                      = "2026-09-24"

# 2026-09-25 (2): no-op line so Atlantis applies the Velero cadence rule merged before its apply (IFRNLLEI01PRD-2887)
