# ========================================================================
# Main Orchestrator - Calls Core and Namespace Modules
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
    repository  = "infrastructure-nl-production"
    site        = "nl"
  }
}

# ========================================================================
# CORE INFRASTRUCTURE MODULES
# ========================================================================

module "nfs_provisioner" {
  source = "./_core/nfs-provisioner"

  nfs_server = var.nfs_server
  nfs_path   = var.nfs_path
}

# NOTE: MetalLB removed - replaced by Cilium LB-IPAM + BGP
# Cilium CNI installed via CLI: cilium install --set kubeProxyReplacement=true

module "cilium_bgp" {
  source = "./_core/cilium"

  lb_pool_start = var.cilium_lb_pool_start
  lb_pool_stop  = var.cilium_lb_pool_stop
  local_asn     = var.cilium_local_asn
  peer_asn      = var.cilium_peer_asn
  peer_address  = var.cilium_peer_address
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

module "ingress_nginx" {
  source = "./_core/ingress-nginx"

  depends_on = [module.cilium_bgp]
}

module "gitlab_agent" {
  source = "./_core/gitlab-agent"

  gitlab_agent_token = var.gitlab_agent_k8s_token
}

module "pod_disruption_budgets" {
  source        = "./_core/pod-disruption-budgets"
  common_labels = local.common_labels
}

module "nl-nas01_csi" {
  source = "./_core/nl-nas01-csi"

  synology_host        = var.nl-nas01_csi_host
  synology_username    = var.nl-nas01_csi_username
  synology_password    = var.nl-nas01_csi_password
  synology_volume_path = var.nl-nas01_csi_volume_path
  chart_version        = var.nl-nas01_csi_chart_version

  enable_velero_integration = false
}

module "cert_manager" {
  source = "./_core/cert-manager"

  depends_on = [module.external_secrets]
}

# ========================================================================
# APPLICATION NAMESPACE MODULES
# ========================================================================

module "monitoring" {
  source = "./namespaces/monitoring"

  common_labels = local.common_labels

  prometheus_storage_size = var.prometheus_storage_size
  grafana_storage_size    = var.grafana_storage_size

  snmp_community = var.snmp_community
  depends_on     = [module.nfs_provisioner]
}

# NOTE: Velero has been migrated to Argo CD management (apps/velero/)

module "argocd" {
  source = "./namespaces/argocd"

  common_labels = local.common_labels

  site            = "nl"
  argocd_hostname = "argocd.${var.domain}"

  argocd_chart_version         = var.argocd_chart_version
  argocd_nodeport              = var.argocd_nodeport
  argocd_ingress_enabled       = var.argocd_ingress_enabled
  argocd_insecure_mode         = var.argocd_insecure_mode
  argocd_notifications_enabled = var.argocd_notifications_enabled
  argocd_dex_enabled           = var.argocd_dex_enabled
  argocd_repositories          = var.argocd_repositories
  argocd_ssh_known_hosts       = var.argocd_ssh_known_hosts
  argocd_matrix_token          = var.argocd_matrix_token

  # server/repo-server replicas + notification prefix: module defaults (2/2, "[ArgoCD]")

  argocd_repo_credentials = {
    "gitlab-repo-creds" = {
      openbao_path = "k8s/argocd/gitlab-repo-creds"
    }
  }

  depends_on = [module.external_secrets, module.ingress_nginx]
}

module "awx" {
  source = "./namespaces/awx"

  common_labels = local.common_labels

  nfs_server                = var.nfs_server
  nfs_path                  = var.nfs_path
  awx_postgres_storage_size = var.awx_postgres_storage_size
  awx_projects_storage_size = var.awx_projects_storage_size

  # Static/imported postgres PV (CSI migration 2024-11-27) — pins the claim
  # to the existing Synology-CSI PV. Empty on GR (operator provisions).
  postgres_volume_name = "pvc-096c2a77-83f8-4472-9c6a-d05354db188b"
}


module "external_secrets" {
  source = "./_core/external-secrets"

  openbao_address = var.openbao_address
  openbao_ca_cert = var.openbao_ca_cert
}

# =============================================================================
# Logging Stack
# =============================================================================
module "logging" {
  source = "./namespaces/logging"

  common_labels        = local.common_labels
  loki_storage_size    = var.loki_storage_size
  loki_retention_days  = var.loki_retention_days
  s3_endpoint          = var.loki_s3_endpoint
  s3_bucket            = var.loki_s3_bucket
  promtail_syslog_port = var.promtail_syslog_port
}

# =============================================================================
# SeaweedFS - Distributed Object Storage (MinIO Replacement)
# =============================================================================
module "seaweedfs" {
  source = "./namespaces/seaweedfs"

  common_labels = local.common_labels

  storage_class_retain          = "synology-csi-nl-nas01-iscsi-retain"
  seaweedfs_chart_version       = var.seaweedfs_chart_version
  volume_storage_size           = var.seaweedfs_volume_storage_size
  volume_min_free_space_percent = var.seaweedfs_volume_min_free_space_percent
  master_storage_size           = var.seaweedfs_master_storage_size
  filer_storage_size            = var.seaweedfs_filer_storage_size
  node_region                   = "nl-lei"

  # Cross-site replication settings
  site_code                     = "nl"
  remote_site_code              = "gr"
  enable_cross_site_replication = true

  # filer.sync resume-offset override (stale-checkpoint recovery floor).
  #
  # IMPORTANT: SeaweedFS v4.01 has counter-intuitive flag semantics. The
  # `-a.fromTsMs` flag controls the b->a goroutine (sync where filer A is the
  # SINK), and `-b.fromTsMs` controls a->b (sync where filer B is the SINK).
  # Verified empirically and against upstream filer_sync.go @ tag 4.01:
  # the a->b goroutine consumes syncOptions.bFromTsMs, b->a consumes aFromTsMs.
  #
  # 2026-05-05 incident: b->a (GR->NL) was stuck at 2025-12-11 19:07:15 UTC
  # because the change-log volumes from that day had been GC'd. The override
  # below forces b->a to start at 2026-05-05 14:31:50 UTC. Once the new offset
  # is persisted (~1 min after pod start), the flag silently no-ops on
  # subsequent restarts because override < stored, acting as a permanent floor.
  # filer_sync_b_from_ts_ms was set in the same incident to add the same floor
  # for a->b (a->b was healthy at the time, but the floor is harmless).
  filer_sync_a_from_ts_ms = 1777991510258 # b->a recovery floor (GR->NL)
  filer_sync_b_from_ts_ms = 1777991510258 # a->b recovery floor (NL->GR)

  depends_on = [module.nl-nas01_csi, module.external_secrets]
}

# Kubernetes Dashboard
module "kubernetes_dashboard" {
  source = "./_core/kubernetes-dashboard"

  dashboard_hostname = "nl-k8s.example.net"
}

# =============================================================================
# Gatus - Status Page
# =============================================================================
module "gatus" {
  source                        = "./namespaces/gatus"
  depends_on                    = [module.ingress_nginx, module.cert_manager]
  gitlab_pipeline_trigger_token = var.gatus_gitlab_pipeline_trigger_token
  haproxy_stats_auth            = var.haproxy_stats_auth
  twilio_account_sid            = var.gatus_twilio_account_sid
  twilio_api_key_sid            = var.gatus_twilio_api_key_sid
  twilio_api_key_secret         = var.gatus_twilio_api_key_secret
  twilio_from_number            = var.gatus_twilio_from_number
  twilio_to_number              = var.gatus_twilio_to_number
}
# =============================================================================
# Well-Known Endpoints (security.txt, etc.)
# =============================================================================
module "well_known" {
  source = "./namespaces/well-known"

  # Domains to serve .well-known endpoints
  domains = [
    "status.example.net",
    "kyriakos.papadopoulos.tech",
  ]

  # cert-manager Certificate via ClusterIssuer letsencrypt-prod (NL only)
  acme_issuer_enabled = true
  cert_issuer_name    = "letsencrypt-prod"
  cert_issuer_kind    = "ClusterIssuer"

  depends_on = [module.ingress_nginx, module.cert_manager]
}

