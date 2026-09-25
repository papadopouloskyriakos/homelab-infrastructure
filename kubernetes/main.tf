# ========================================================================
# Main Orchestrator - Calls Core and Namespace Modules
# ========================================================================
# CANONICAL FILE — byte-identical in the NL and GR repos (mirror campaign
# 2026-08-16). Every site-specific value is a var.* fed from this repo's
# terraform.tfvars (or the Atlantis TF_VAR_* environment for secrets).
# The site-specific CSI storage backend lives in site-storage.tf, which is
# the ONLY mirror-exempt root file (like namespaces/monitoring/scrape-estate.tf).
# ========================================================================

terraform {
  required_version = ">= 1.0"

  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 3.2.0"
    }
    helm = {
      source  = "hashicorp/helm"
      version = "~> 3.2.0"
    }
  }

  backend "http" {}
}

# -------------------------------------------------------------------------
# Common Labels
# -------------------------------------------------------------------------
locals {
  common_labels = {
    environment = "production"
    managed-by  = "opentofu"
    repository  = var.repository_label
    site        = var.site
  }
}

# ========================================================================
# CORE INFRASTRUCTURE MODULES
# ========================================================================

# Gated for third-site readiness (IFRNLLEI01PRD-2403): a site without a NAS
# passes nfs_enabled = false. moved{} keeps NL/GR state on the new [0] address.
moved {
  from = module.nfs_provisioner
  to   = module.nfs_provisioner[0]
}

module "nfs_provisioner" {
  count  = var.nfs_enabled ? 1 : 0
  source = "./_core/nfs-provisioner"

  nfs_server        = var.nfs_server
  nfs_path          = var.nfs_path
  archive_on_delete = var.archive_on_delete
}

# NOTE: MetalLB removed - replaced by Cilium LB-IPAM + BGP
# Cilium CNI installed via CLI: cilium install --set kubeProxyReplacement=true

module "cilium_bgp" {
  source = "./_core/cilium"

  # Site identity
  cluster_name = var.cluster_name
  cluster_id   = var.cluster_id
  k8s_api_host = var.k8s_api_host
  pod_cidr     = var.pod_cidr

  # BGP Configuration
  lb_pool_start = var.cilium_lb_pool_start
  lb_pool_stop  = var.cilium_lb_pool_stop
  local_asn     = var.cilium_local_asn
  peer_asn      = var.cilium_peer_asn
  peer_address  = var.cilium_peer_address

  # ClusterMesh - remote cluster connection
  clustermesh_remote_cluster_name = var.clustermesh_remote_cluster_name
  clustermesh_remote_endpoint     = var.clustermesh_remote_endpoint

  # Third-site gates (IFRNLLEI01PRD-2403) — NL/GR pass true/true/1350,
  # preserving the historical rendering byte-for-byte.
  clustermesh_enabled          = var.clustermesh_enabled
  cilium_bgp_enabled           = var.cilium_bgp_enabled
  cilium_lb_ipam_enabled       = var.cilium_lb_ipam_enabled
  spire_storage_class          = var.spire_storage_class
  cilium_mtu                   = var.cilium_mtu
  cilium_devices               = var.cilium_devices
  cilium_direct_routing_device = var.cilium_direct_routing_device

  # Hubble UI
  hubble_hostname = var.hubble_hostname
}

module "tetragon" {
  source = "./_core/tetragon"

  # Disable policies for initial deploy - CRDs installed by Helm
  # Re-enable after Tetragon is running
  enable_process_exec_policy         = false
  enable_sensitive_files_policy      = true
  enable_privilege_escalation_policy = true
  enable_kubectl_exec_policy         = true

  # ServiceMonitor for Prometheus
  service_monitor_enabled = true

  # Rate limit exports (events per second)
  export_rate_limit = 1000

  depends_on = [module.cilium_bgp]
}

module "reloader" {
  source = "./_core/reloader"

  depends_on = [module.cilium_bgp]
}

# Per-workload admission policy; see _core/kyverno/main.tf for why PSA alone
# cannot close CIS 5.2 here and why phase 1 is audit-only. Gated per-site:
# NL/GR run it AUDIT-ONLY (verify_images_enabled = false), notrf01 additionally
# enforces the cosign policy on its own Hub image.
module "kyverno" {
  count  = var.kyverno_enabled ? 1 : 0
  source = "./_core/kyverno"

  verify_images_enabled = var.kyverno_verify_images_enabled

  depends_on = [module.cilium_bgp]
}

# notrf01 ran this module un-counted until 2026-09-20; moved{} maps its state
# onto [0]. On NL/GR the source address does not exist and this is a no-op.
moved {
  from = module.kyverno
  to   = module.kyverno[0]
}

module "metrics_server" {
  source = "./_core/metrics-server"

  depends_on = [module.cilium_bgp]
}

module "ingress_nginx" {
  source = "./_core/ingress-nginx"

  default_ssl_certificate = var.ingress_default_ssl_certificate
  csp_header              = var.ingress_csp_header
  modsecurity_rule_engine = var.modsecurity_rule_engine
  modsecurity_extra_rules = var.modsecurity_extra_rules

  depends_on = [module.cilium_bgp]
}

module "gitlab_agent" {
  source = "./_core/gitlab-agent"

  gitlab_agent_token = var.gitlab_agent_k8s_token
  agent_name         = var.gitlab_agent_name
  kas_address        = var.gitlab_kas_address

  depends_on = [module.external_secrets]
}

module "pod_disruption_budgets" {
  source        = "./_core/pod-disruption-budgets"
  common_labels = local.common_labels

  metrics_server_selector = var.metrics_server_selector
}

# NOTE: the per-site CSI storage backend (NL: module "nl-nas01_csi",
# GR: module "democratic_csi") is declared in site-storage.tf — the only
# mirror-exempt root file.

module "cert_manager" {
  source = "./_core/cert-manager"

  acme_issuer_enabled = var.acme_issuer_enabled
  install_crds        = var.install_crds
  internal_ca_enabled = var.internal_ca_enabled

  depends_on = [module.external_secrets]
}

# ========================================================================
# APPLICATION NAMESPACE MODULES
# ========================================================================

module "monitoring" {
  source = "./namespaces/monitoring"

  common_labels = local.common_labels

  prometheus_storage_size       = var.prometheus_storage_size
  grafana_storage_size          = var.grafana_storage_size
  grafana_storage_class         = var.grafana_storage_class
  grafana_replicas              = var.grafana_replicas
  node_exporter_port            = var.node_exporter_port
  alertmanager_storage_size     = var.alertmanager_storage_size
  thanos_store_storage_size     = var.thanos_store_storage_size
  thanos_compactor_storage_size = var.thanos_compactor_storage_size
  thanos_compactor_replicas     = var.thanos_compactor_replicas
  seaweedfs_floor_percent       = var.seaweedfs_volume_min_free_space_percent
  seaweedfs_enabled             = var.seaweedfs_enabled
  temporary_overrides           = var.temporary_overrides
  thanos_retention_raw          = var.thanos_retention_raw
  thanos_retention_5m           = var.thanos_retention_5m
  thanos_retention_1h           = var.thanos_retention_1h
  thanos_delete_delay           = var.thanos_delete_delay
  snmp_community                = var.snmp_community

  # --- site identity ---
  # monitoring's cluster_name is the SHORT site code (nl/gr),
  # not the full kubeadm cluster name — hence var.site_code here.
  site         = var.site
  cluster_name = var.site_code
  node_region  = var.node_region

  # --- storage (MUST match live StatefulSet templates — immutable) ---
  prometheus_storage_class   = var.prometheus_storage_class
  alertmanager_storage_class = var.alertmanager_storage_class
  thanos_storage_class       = var.thanos_storage_class

  # --- alerting ---
  alert_webhook_url      = var.alert_webhook_url
  paging_bridge_url      = var.paging_bridge_url
  tg_webhook_url         = var.tg_webhook_url
  wal_healer_webhook_url = var.wal_healer_webhook_url

  # --- scrape targets ---
  # estate_scrape_enabled must be true on exactly ONE Prometheus (NL) —
  # see namespaces/monitoring/scrape-estate.tf (mirror-exempt, GR stub).
  estate_scrape_enabled         = var.estate_scrape_enabled
  node_root_floor_alert_enabled = var.node_root_floor_alert_enabled
  node_root_floor_threshold     = var.node_root_floor_threshold
  bgpalerter_enabled            = var.bgpalerter_enabled
  asa_snmp_enabled              = var.asa_snmp_enabled
  snmp_asa_target               = var.snmp_asa_target
  snmp_asa_device               = var.snmp_asa_device
  snmp_syno_target              = var.snmp_syno_target
  snmp_syno_community           = var.snmp_syno_community
  etcd_endpoints                = var.etcd_endpoints
  frr_route_reflector_targets   = var.frr_route_reflector_targets
  pve_hosts                     = var.pve_hosts
  frr_edge_targets              = var.frr_edge_targets
  ipsec_edge_targets            = var.ipsec_edge_targets

  # --- thanos cross-site identity ---
  site_code                      = var.site_code
  remote_site_code               = var.remote_site_code
  thanos_bucket_name             = var.thanos_bucket_name
  thanos_s3_endpoint             = var.thanos_s3_endpoint
  thanos_openbao_secret_path     = var.thanos_s3_secret_path
  thanos_remote_enabled          = var.thanos_remote_enabled
  thanos_remote_store_endpoint   = var.thanos_remote_store_endpoint
  thanos_remote_sidecar_endpoint = var.thanos_remote_sidecar_endpoint
  thanos_query_hostname          = var.thanos_query_hostname

  # --- prometheus remote-write (third-site hub/satellite; defaults render nothing) ---
  prometheus_remote_write_url              = var.prometheus_remote_write_url
  prometheus_remote_write_receiver_enabled = var.prometheus_remote_write_receiver_enabled

  # --- ingress hostnames ---
  prometheus_hostname = var.prometheus_hostname
  grafana_hostname    = var.grafana_hostname
  goldpinger_hostname = var.goldpinger_hostname

  depends_on = [module.nfs_provisioner, module.external_secrets]
}

# NOTE: Velero has been migrated to Argo CD management (apps/velero/)

module "argocd" {
  source = "./namespaces/argocd"

  common_labels = local.common_labels

  site            = var.site
  argocd_hostname = var.argocd_hostname

  argocd_chart_version         = var.argocd_chart_version
  argocd_nodeport              = var.argocd_nodeport
  argocd_ingress_enabled       = var.argocd_ingress_enabled
  argocd_insecure_mode         = var.argocd_insecure_mode
  argocd_server_replicas       = var.argocd_server_replicas
  argocd_repo_server_replicas  = var.argocd_repo_server_replicas
  argocd_notifications_enabled = var.argocd_notifications_enabled
  argocd_notification_prefix   = var.argocd_notification_prefix
  argocd_dex_enabled           = var.argocd_dex_enabled
  argocd_repositories          = var.argocd_repositories
  argocd_ssh_known_hosts       = var.argocd_ssh_known_hosts
  argocd_matrix_token          = var.argocd_matrix_token
  argocd_repo_credentials      = var.argocd_repo_credentials

  depends_on = [module.external_secrets, module.ingress_nginx]
}

# Gated for third-site readiness (IFRNLLEI01PRD-2403): a site without AWX
# passes awx_enabled = false. moved{} keeps NL/GR state on the new [0] address.
moved {
  from = module.awx
  to   = module.awx[0]
}

module "awx" {
  count  = var.awx_enabled ? 1 : 0
  source = "./namespaces/awx"

  common_labels = local.common_labels

  nfs_server                = var.nfs_server
  nfs_path                  = var.nfs_path
  awx_postgres_storage_size = var.awx_postgres_storage_size
  awx_projects_storage_size = var.awx_projects_storage_size

  # Asymmetric by history — NL's live NFS dir is "projects", GR's is
  # "awx-projects". Renaming the live directory would orphan project data.
  awx_projects_nfs_subpath = var.awx_projects_nfs_subpath

  # Postgres provisioning mode: NL statically binds the imported Synology-CSI
  # PV (CSI migration 2024-11-27) via awx_postgres_volume_name; GR passes ""
  # (operator provisions dynamically on awx_postgres_storage_class).
  postgres_storage_class = var.awx_postgres_storage_class
  postgres_volume_name   = var.awx_postgres_volume_name

  awx_ingress_enabled = var.awx_ingress_enabled
  awx_hostname        = var.awx_hostname

  depends_on = [module.nfs_provisioner]
}

module "external_secrets" {
  source = "./_core/external-secrets"

  openbao_address     = var.openbao_address
  openbao_ca_cert     = var.openbao_ca_cert
  eso_auth_mount_path = var.eso_auth_mount_path
}

# Backup gateway: rclone `serve s3` over a crypt remote on Hetzner Object Storage
# (IFRNLLEI01PRD-2850, 2026-09-23). Every backup/metrics/log consumer writes
# through it; nothing reaches Hetzner unencrypted and only this module's SA can
# read the Hetzner credential. Gated per site; new module, no moved {} needed.
module "backup_gateway" {
  count  = var.backup_gateway_enabled ? 1 : 0
  source = "./namespaces/backup-gateway"

  common_labels       = local.common_labels
  replicas            = var.backup_gateway_replicas
  allowed_namespaces  = var.backup_gateway_allowed_namespaces
  allow_host_ingress  = var.backup_gateway_allow_host_ingress
  openbao_address     = var.openbao_address
  openbao_ca_cert     = var.openbao_ca_cert
  eso_auth_mount_path = var.eso_auth_mount_path

  depends_on = [module.external_secrets, module.reloader]
}

# CloudNativePG operator — DB tier (platform-only: operator + CRDs; Cluster CRs
# are app-tier). Gated: only sites running an in-cluster Postgres tier enable it
# (notrf01 = true for the omoikane migration; NL/GR = false). New module, so no
# moved{} block is needed — count=0 sites simply never create it.
module "cnpg_operator" {
  count  = var.cnpg_enabled ? 1 : 0
  source = "./_core/cnpg-operator"

  common_labels           = local.common_labels
  service_monitor_enabled = var.cnpg_service_monitor_enabled
}

# Every site runs CNPG clusters (NL/GR: seaweedfs-filer-meta; NO: the omoikane and
# meshsat databases too), whether or not this repo installs the operator, so the
# janitor is not gated on cnpg_enabled (IFRNLLEI01PRD-2850).
module "cnpg_janitor" {
  source = "./_core/cnpg-janitor"

  common_labels = local.common_labels
}

# =============================================================================
# Logging Stack
# =============================================================================
module "logging" {
  source = "./namespaces/logging"

  common_labels                        = local.common_labels
  loki_storage_size                    = var.loki_storage_size
  loki_storage_class                   = var.loki_storage_class
  loki_retention_days                  = var.loki_retention_days
  s3_endpoint                          = var.loki_s3_endpoint
  s3_bucket                            = var.loki_s3_bucket
  s3_secret_path                       = var.loki_s3_secret_path
  s3_secret_access_key_property        = var.loki_s3_secret_access_key_property
  s3_secret_secret_key_property        = var.loki_s3_secret_secret_key_property
  s3_legacy_endpoint                   = var.loki_s3_legacy_endpoint
  s3_legacy_secret_path                = var.loki_s3_legacy_secret_path
  s3_legacy_secret_access_key_property = var.loki_s3_legacy_secret_access_key_property
  s3_legacy_secret_secret_key_property = var.loki_s3_legacy_secret_secret_key_property
  s3_cutover_date                      = var.loki_s3_cutover_date
  promtail_syslog_port                 = var.promtail_syslog_port
  promtail_syslog_lb_ip                = var.promtail_syslog_lb_ip
  loki_ruler_enabled                   = var.loki_ruler_enabled

  depends_on = [module.seaweedfs, module.external_secrets]
}

# =============================================================================
# SeaweedFS - Distributed Object Storage (MinIO Replacement)
# =============================================================================
module "seaweedfs" {
  count  = var.seaweedfs_enabled ? 1 : 0
  source = "./namespaces/seaweedfs"

  common_labels = local.common_labels

  storage_class_retain          = var.storage_class_retain
  seaweedfs_chart_version       = var.seaweedfs_chart_version
  seaweedfs_image_version       = var.seaweedfs_image_version
  filer_store                   = var.seaweedfs_filer_store
  filer_meta_db_enabled         = var.seaweedfs_filer_meta_db_enabled
  filer_meta_backup_endpoint    = var.seaweedfs_filer_meta_backup_endpoint
  filer_meta_backup_bucket      = var.seaweedfs_filer_meta_backup_bucket
  canary_s3_endpoint            = var.seaweedfs_canary_s3_endpoint
  volume_storage_size           = var.seaweedfs_volume_storage_size
  volume_min_free_space_percent = var.seaweedfs_volume_min_free_space_percent
  volume_max_volumes            = var.seaweedfs_volume_max_volumes
  volume_size_limit_mb          = var.seaweedfs_volume_size_limit_mb
  volume_compaction_mbps        = var.seaweedfs_volume_compaction_mbps
  vacuum_garbage_threshold      = var.seaweedfs_vacuum_garbage_threshold
  vacuum_schedule               = var.seaweedfs_vacuum_schedule
  expected_compactor_replicas   = var.thanos_compactor_replicas
  bucket_quotas_mb              = var.seaweedfs_bucket_quotas_mb
  tolerate_disk_pressure        = var.seaweedfs_tolerate_disk_pressure
  master_storage_size           = var.seaweedfs_master_storage_size
  filer_storage_size            = var.seaweedfs_filer_storage_size
  node_region                   = var.node_region

  master_hostname  = var.seaweedfs_master_hostname
  s3_hostname      = var.s3_hostname
  repository_label = var.repository_label

  # Cross-site replication settings. NL runs the single bidirectional
  # filer.sync deployment (enable_cross_site_replication = true); GR is
  # identity-only (false).
  site_code                     = var.site_code
  remote_site_code              = var.remote_site_code
  enable_cross_site_replication = var.enable_cross_site_replication

  # filer.sync resume-offset override (stale-checkpoint recovery floor).
  #
  # IMPORTANT: SeaweedFS v4.01 has counter-intuitive flag semantics. The
  # `-a.fromTsMs` flag controls the b->a goroutine (sync where filer A is the
  # SINK), and `-b.fromTsMs` controls a->b (sync where filer B is the SINK).
  # Verified empirically and against upstream filer_sync.go @ tag 4.01:
  # the a->b goroutine consumes syncOptions.bFromTsMs, b->a consumes aFromTsMs.
  #
  # 2026-05-05 incident: b->a (GR->NL) was stuck at 2025-12-11 19:07:15 UTC
  # because the change-log volumes from that day had been GC'd. NL's tfvars
  # override forces b->a to start at 2026-05-05 14:31:50 UTC. Once the new
  # offset is persisted (~1 min after pod start), the flag silently no-ops on
  # subsequent restarts because override < stored, acting as a permanent floor.
  # filer_sync_b_from_ts_ms was set in the same incident to add the same floor
  # for a->b (a->b was healthy at the time, but the floor is harmless).
  # GR passes 0/0 (no override; the sync deployment does not run there).
  filer_sync_a_from_ts_ms = var.filer_sync_a_from_ts_ms
  filer_sync_b_from_ts_ms = var.filer_sync_b_from_ts_ms

  depends_on = [module.external_secrets]
}

# Kubernetes Dashboard
module "kubernetes_dashboard" {
  source = "./_core/kubernetes-dashboard"

  dashboard_hostname = var.dashboard_hostname
}

# =============================================================================
# Gatus - Status Page
# =============================================================================
module "gatus" {
  source            = "./namespaces/gatus"
  seaweedfs_enabled = var.seaweedfs_enabled
  depends_on        = [module.ingress_nginx, module.cert_manager, module.monitoring]

  # Site identity (gatus's site_code is the short site tag "nl"/"gr")
  site_code = var.site
  site_name = var.site_name
  timezone  = var.timezone

  # Site endpoints / thresholds
  gatus_hostname               = var.gatus_hostname
  prometheus_hostname          = var.prometheus_hostname
  expected_frr_bgp_sessions    = var.expected_frr_bgp_sessions
  expected_cilium_bgp_sessions = var.expected_cilium_bgp_sessions

  # Storage / TLS (NL issues its own ACME cert; GR serves the NL wildcard)
  storage_class_delete = var.storage_class_delete
  acme_issuer_enabled  = var.acme_issuer_enabled
  tls_secret_name      = var.gatus_tls_secret_name

  # Paging: native ntfy provider (2026-08-25 cutover — Twilio + the dead
  # GitLab-pipeline provider removed). Arms only when all three gatus_ntfy_*
  # values are present (NL: TF_VAR_gatus_ntfy_* in the Atlantis env +
  # OpenBao ci/gatus-ntfy for drift-CI; GR/NO deliberately unset = silent).
  ntfy_url   = var.gatus_ntfy_url
  ntfy_topic = var.gatus_ntfy_topic
  ntfy_token = var.gatus_ntfy_token

  haproxy_stats_auth = var.haproxy_stats_auth
}

# =============================================================================
# Well-Known Endpoints (security.txt, etc.)
# =============================================================================
module "well_known" {
  source = "./namespaces/well-known"

  # Domains to serve .well-known endpoints — same on both sites
  # (active-active via DNS round-robin / BGP anycast)
  domains = [
    "status.example.net",
    "kyriakos.papadopoulos.tech",
  ]

  # cert-manager Certificate via ClusterIssuer letsencrypt-prod on NL only;
  # GR (acme_issuer_enabled = false) serves the NL-issued wildcard from OpenBao.
  acme_issuer_enabled = var.acme_issuer_enabled
  cert_issuer_name    = "letsencrypt-prod"
  cert_issuer_kind    = "ClusterIssuer"

  depends_on = [module.ingress_nginx, module.cert_manager]
}

# The seaweedfs module gained a count gate on 2026-09-25 (NL/GR retired their
# stores); this keeps notrf01's live state in place. Spent once every site has
# applied it: delete then (the imports.tf/moved.tf lifecycle, k8s/CLAUDE.md).
moved {
  from = module.seaweedfs
  to   = module.seaweedfs[0]
}
