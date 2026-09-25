variable "node_root_floor_alert_enabled" {
  description = "Emit NodeRootFilesystemBelowStorageFloor. Only meaningful where the node ROOT filesystem is the storage floor, i.e. LocalPV-backed sites (notrf01). ⚠ NOT ported to NL/GR on purpose: NL's Prometheus scrapes the whole estate, so an unscoped node rule there covers PVE/iot/VPS hosts that have nothing to do with a SeaweedFS floor, and nlgpu01 already sits at 19.8%% free, so notrf01's 22%% threshold would fire the moment it was deployed. An alert that is on at birth is an alert that gets ignored."
  type        = bool
  default     = false
}

variable "node_root_floor_threshold" {
  description = "Free-fraction below which NodeRootFilesystemBelowStorageFloor fires. notrf01 uses 0.22: five points above its 17%% SeaweedFS floor, deliberately not 0.25 because dmz01 sat at 25.3%% and would have fired at birth."
  type        = string
  default     = "0.22"
}

# =============================================================================
# Variables for Monitoring Module
# =============================================================================

variable "common_labels" {
  description = "Common labels to apply to resources (root supplies environment/managed-by/repository/site)"
  type        = map(string)
  default     = {}
}

# -----------------------------------------------------------------------------
# Site Identity
# -----------------------------------------------------------------------------
variable "site" {
  description = "Short site identifier for metric labels (nl or gr)"
  type        = string
  default     = "nl"
}

variable "cluster_name" {
  description = "Cluster name for Prometheus externalLabels (Thanos deduplication)"
  type        = string
  default     = "nl"
}

variable "node_region" {
  description = "topology.kubernetes.io/region value for node selection (nl-lei or gr-skg)"
  type        = string
  default     = "nl-lei"
}

# -----------------------------------------------------------------------------
# Prometheus / Alertmanager / Grafana
# -----------------------------------------------------------------------------
variable "prometheus_retention" {
  description = "Prometheus LOCAL TSDB retention. Long-term storage is Thanos's job, not Prometheus's (see k8s/CLAUDE.md — the old 1095d default here was never true of the local TSDB and misled a capacity investigation on 2026-07-30)."
  type        = string
  default     = "24h"
}

variable "prometheus_storage_size" {
  description = "Prometheus PVC size"
  type        = string
  default     = "200Gi"
}

variable "prometheus_storage_class" {
  description = "StorageClass for the Prometheus volumeClaimTemplate. MUST match the live StatefulSet template per side — volumeClaimTemplates are immutable, so a mismatch fails the helm upgrade rather than resizing/reclassing."
  type        = string
  default     = "synology-csi-nl-nas01-iscsi-delete"
}

variable "alertmanager_storage_class" {
  description = "StorageClass for the Alertmanager volumeClaimTemplate (same immutability caveat as prometheus_storage_class)."
  type        = string
  default     = "synology-csi-nl-nas01-iscsi-delete"
}

variable "alertmanager_storage_size" {
  description = "Alertmanager PVC size (volumeClaimTemplate — immutable live; keep matching the deployed value)"
  type        = string
  default     = "10Gi"
}

variable "prometheus_remote_write_url" {
  description = "Prometheus remote_write target URL. \"\" (default) omits the remoteWrite key from the rendered Helm values entirely — the historical behavior."
  type        = string
  default     = ""
}

variable "prometheus_remote_write_receiver_enabled" {
  description = "Enable prometheusSpec.enableRemoteWriteReceiver. false (default) omits the key from the rendered Helm values entirely — the historical behavior."
  type        = bool
  default     = false
}

# NOTE: grafana_admin_password removed - now sourced from OpenBao via ExternalSecret

variable "grafana_storage_size" {
  description = "Grafana PVC size"
  type        = string
  default     = "20Gi"
}

# -----------------------------------------------------------------------------
# Alertmanager Receivers (site-gated: empty string disables the receiver+route)
# -----------------------------------------------------------------------------
variable "alert_webhook_url" {
  description = "n8n Prometheus Alert Receiver webhook URL (default receiver webhook-n8n)"
  type        = string
  default     = "https://n8n.example.net/webhook/prometheus-alert"
}

variable "paging_bridge_url" {
  description = "Paging bridge /alert URL (ntfy push + ULTRA-only SMS, 2026-08-25 cutover; formerly the Twilio bridge). Empty string disables the page-tier1 + page-heartbeat receivers and routes."
  type        = string
  default     = "http://10.0.X.X:9106/alert"
}

variable "tg_webhook_url" {
  description = "Territory Grounder ingest URL (NL-estate single instance). Empty string disables the webhook-tg receiver/route AND the tg-ingest-token ExternalSecret + Alertmanager secret mount."
  type        = string
  default     = "https://territory-grounder.example.net/api/v1/ingest/prometheus-alertmanager"
}

variable "wal_healer_webhook_url" {
  description = "n8n WAL-healer webhook URL for PrometheusTSDBCompactionsFailing self-heal. Empty string disables the webhook-wal-healer receiver and route."
  type        = string
  default     = ""
}

# -----------------------------------------------------------------------------
# Thanos Version & Image
# -----------------------------------------------------------------------------
variable "thanos_version" {
  description = "Thanos container image version (also used by the Prometheus sidecar)"
  type        = string
  default     = "v0.42.4"
}

# -----------------------------------------------------------------------------
# Site Configuration (for Cluster Mesh)
# -----------------------------------------------------------------------------
variable "site_code" {
  description = "Short site identifier (nl or gr) — used in cross-site Thanos service NAMES; do not change on a live cluster"
  type        = string
  default     = "nl"
}

variable "remote_site_code" {
  description = "Short identifier for remote site"
  type        = string
  default     = "gr"
}

# -----------------------------------------------------------------------------
# S3 Object Storage Configuration
# -----------------------------------------------------------------------------
variable "thanos_bucket_name" {
  description = "SeaweedFS bucket name for Thanos blocks (thanos-nl / thanos-gr)"
  type        = string
  default     = "thanos-nl"
}

variable "thanos_s3_endpoint" {
  description = "SeaweedFS S3 endpoint"
  type        = string
  default     = "seaweedfs-s3.seaweedfs.svc.cluster.local:8333"
}

variable "thanos_openbao_secret_path" {
  description = "OpenBao secret path for Thanos S3 credentials"
  type        = string
  default     = "k8s/thanos/s3-credentials"
}

# -----------------------------------------------------------------------------
# Storage Configuration
# -----------------------------------------------------------------------------
variable "thanos_storage_class" {
  description = "Storage class for Thanos PVCs"
  type        = string
  default     = "synology-csi-nl-nas01-iscsi-delete"
}

variable "thanos_store_storage_size" {
  description = "Storage size for Thanos Store Gateway cache"
  type        = string
  default     = "20Gi"
}

variable "thanos_compactor_storage_size" {
  description = "Storage size for Thanos Compactor working directory"
  type        = string
  default     = "50Gi"
}

# -----------------------------------------------------------------------------
# Retention Configuration
# -----------------------------------------------------------------------------
variable "thanos_retention_raw" {
  description = "Retention for raw resolution data"
  type        = string
  default     = "30d"
}

variable "thanos_retention_5m" {
  description = "Retention for 5-minute downsampled data"
  type        = string
  default     = "120d"
}

variable "thanos_retention_1h" {
  description = "Retention for 1-hour downsampled data"
  type        = string
  default     = "365d"
}

variable "thanos_delete_delay" {
  description = "Thanos compactor -delete-delay. Time a block stays marked-for-deletion before removal. The 48h default is a safety margin for undoing a bad retention change; on a site whose OS, containers and every PV share one 160G root disk it also means a retention cut reclaims NOTHING for two days, which is useless when the disk is the emergency."
  type        = string
  default     = "48h"
}

# -----------------------------------------------------------------------------
# Replica Configuration
# -----------------------------------------------------------------------------
variable "thanos_query_replicas" {
  description = "Number of Thanos Query replicas"
  type        = number
  default     = 2
}

variable "thanos_store_replicas" {
  description = "Number of Thanos Store Gateway replicas"
  type        = number
  default     = 2
}

# -----------------------------------------------------------------------------
# Resource Configuration - Query
# -----------------------------------------------------------------------------
variable "thanos_query_cpu_request" {
  description = "CPU request for Thanos Query"
  type        = string
  default     = "100m"
}

variable "thanos_query_memory_request" {
  description = "Memory request for Thanos Query"
  type        = string
  default     = "256Mi"
}

variable "thanos_query_cpu_limit" {
  description = "CPU limit for Thanos Query"
  type        = string
  default     = "500m"
}

variable "thanos_query_memory_limit" {
  description = "Memory limit for Thanos Query"
  type        = string
  default     = "1Gi"
}

# -----------------------------------------------------------------------------
# Resource Configuration - Store Gateway
# -----------------------------------------------------------------------------
variable "thanos_store_cpu_request" {
  description = "CPU request for Thanos Store Gateway"
  type        = string
  default     = "100m"
}

variable "thanos_store_memory_request" {
  description = "Memory request for Thanos Store Gateway"
  type        = string
  default     = "512Mi"
}

variable "thanos_store_cpu_limit" {
  description = "CPU limit for Thanos Store Gateway"
  type        = string
  default     = "1"
}

variable "thanos_store_memory_limit" {
  description = "Memory limit for Thanos Store Gateway"
  type        = string
  default     = "2Gi"
}

# -----------------------------------------------------------------------------
# Resource Configuration - Compactor
# -----------------------------------------------------------------------------
variable "thanos_compactor_cpu_request" {
  description = "CPU request for Thanos Compactor"
  type        = string
  default     = "100m"
}

variable "thanos_compactor_memory_request" {
  description = "Memory request for Thanos Compactor"
  type        = string
  default     = "512Mi"
}

variable "thanos_compactor_cpu_limit" {
  description = "CPU limit for Thanos Compactor"
  type        = string
  default     = "1"
}

variable "thanos_compactor_memory_limit" {
  description = "Memory limit for Thanos Compactor"
  type        = string
  default     = "2Gi"
}

variable "temporary_overrides" {
  description = "Below-standard settings registered as temporary, {name = \"YYYY-MM-DD\"}; TemporaryOverrideExpired pages after the date (temporary-overrides-alerts.tf)."
  type        = map(string)
  default     = {}
  validation {
    condition     = alltrue([for d in values(var.temporary_overrides) : can(regex("^\\d{4}-\\d{2}-\\d{2}$", d))])
    error_message = "temporary_overrides values must be YYYY-MM-DD dates."
  }
}

variable "seaweedfs_floor_percent" {
  description = "The site's SeaweedFS volume -minFreeSpacePercent (root var seaweedfs_volume_min_free_space_percent). SeaweedFSWillFillSoon forecasts the time to THIS line, not to zero, because below it every volume goes read-only."
  type        = number
  default     = 5
}

variable "thanos_compactor_replicas" {
  description = "Thanos Compactor replicas - 0 (parked) or 1 only; the compactor cannot run HA. GR parks it at 0: compactor backlog churn on the gr-pve01 rpool (which hosts all 6 GR k8s VMs) starves etcd - IFRGRSKG01PRD-313."
  type        = number
  default     = 1

  validation {
    condition     = var.thanos_compactor_replicas >= 0 && var.thanos_compactor_replicas <= 1
    error_message = "thanos_compactor_replicas must be 0 or 1 - the compactor cannot run HA."
  }
}

# -----------------------------------------------------------------------------
# Remote Site Configuration
# -----------------------------------------------------------------------------
variable "thanos_remote_enabled" {
  description = "Include the remote site's store + sidecar endpoints in Thanos Query args (requires ClusterMesh). false omits the two --endpoint args; true renders the historical arg list byte-identically."
  type        = bool
  default     = true
}

variable "thanos_remote_store_endpoint" {
  description = "Remote site's Thanos Store Gateway endpoint"
  type        = string
  default     = "dnssrv+_grpc._tcp.thanos-store-gr.monitoring.svc.cluster.local"
}

variable "thanos_remote_sidecar_endpoint" {
  description = "Remote site's Thanos Sidecar endpoint (via Cluster Mesh)"
  type        = string
  default     = "dnssrv+_grpc._tcp.thanos-sidecar-gr.monitoring.svc.cluster.local"
}

# -----------------------------------------------------------------------------
# Ingress Configuration
# -----------------------------------------------------------------------------
variable "thanos_ingress_enabled" {
  description = "Enable ingress for Thanos Query UI"
  type        = bool
  default     = true
}

variable "thanos_query_hostname" {
  description = "Hostname for Thanos Query ingress"
  type        = string
  default     = "nl-thanos.example.net"
}

variable "prometheus_ingress_enabled" {
  description = "Enable ingress for Prometheus"
  type        = bool
  default     = true
}

variable "prometheus_hostname" {
  description = "Hostname for Prometheus ingress"
  type        = string
  default     = "nl-prometheus.example.net"
}

variable "grafana_ingress_enabled" {
  description = "Enable ingress for Grafana"
  type        = bool
  default     = true
}

variable "grafana_hostname" {
  description = "Hostname for Grafana ingress"
  type        = string
  default     = "grafana.example.net"
}

variable "goldpinger_hostname" {
  description = "Hostname for Goldpinger ingress"
  type        = string
  default     = "goldpinger.example.net"
}

# =============================================================================
# Network Monitoring
# =============================================================================

variable "snmp_community" {
  description = "SNMP community string for ASA firewalls"
  type        = string
  sensitive   = true
}

variable "asa_snmp_enabled" {
  description = "Deploy the ASA SNMP exporter resources (snmp-exporter.tf) and emit the snmp-asa scrape job. false = site has no ASA; true renders the historical config byte-identically."
  type        = bool
  default     = true
}

variable "snmp_asa_target" {
  description = "Local-site ASA firewall SNMP target IP (each cluster scrapes ONLY its own ASA)"
  type        = string
  default     = "10.0.X.X"
}

variable "snmp_asa_device" {
  description = "Device label for the local-site ASA SNMP scrape job"
  type        = string
  default     = "nlfw01"
}

variable "snmp_syno_target" {
  description = "Local-site Synology NAS SNMP target IP (IFRNLLEI01PRD-2605). Empty string = site has no NAS to scrape; the snmp-syno job is not emitted."
  type        = string
  default     = ""
}

variable "snmp_syno_community" {
  description = "SNMP community for the local-site NAS (differs from the ASA community). Sensitive; only meaningful where snmp_syno_target is set."
  type        = string
  sensitive   = true
  default     = ""
}

variable "snmp_syno_device" {
  description = "Device label for the local-site NAS SNMP scrape job"
  type        = string
  default     = "nl-nas01"
}

# =============================================================================
# FRR / IPsec Exporter Targets
# =============================================================================

variable "frr_route_reflector_targets" {
  description = "FRR exporter targets for route reflector VMs"
  type        = list(string)
  default = [
    "10.0.X.X:9342", # NL-FRR01 (DMZ)
    "10.0.X.X:9342", # NL-FRR02 (DMZ)
    "10.0.X.X:9342",  # GR-FRR01 (DMZ)
    "10.0.X.X:9342",  # GR-FRR02 (DMZ)
  ]
}

variable "frr_edge_targets" {
  description = "FRR exporter targets for edge nodes"
  type        = list(string)
  default = [
    "10.255.2.11:9342", # CH Edge
    "10.255.3.11:9342", # NO Edge
    "10.255.6.11:9342", # TX Edge
  ]
}

variable "ipsec_edge_targets" {
  description = "IPsec exporter targets for edge nodes"
  type        = list(string)
  default = [
    "10.255.2.11:9536", # CH Edge
    "10.255.3.11:9536", # NO Edge
    "10.255.6.11:9536", # TX Edge
  ]
}

# =============================================================================
# Estate Scrape Jobs (NL-only estate targets — see scrape-estate.tf)
# =============================================================================

variable "bgpalerter_enabled" {
  description = "Run BGPalerter on this cluster. Exactly ONE site (NL) should: every site watches the same prefix via the same global feed and mails the same address, so additional copies only multiply notifications. Same single-site rule as estate_scrape_enabled."
  type        = bool
  default     = true
}

variable "estate_scrape_enabled" {
  description = "Emit the NL-estate additionalScrapeConfigs jobs (chatops, omoikane, crowdsec, fisha, iot, edge node_exporter, frr-dmz). Exactly one cluster (NL) scrapes these targets; enabling on both would double-scrape the estate."
  type        = bool
  default     = true
}

# =============================================================================
# etcd Scrape Endpoints (control-plane node IPs)
# =============================================================================

variable "etcd_endpoints" {
  description = "Control-plane node IPs for the kubeEtcd scrape (client port :2379, mTLS)"
  type        = list(string)
  default     = ["10.0.X.X", "10.0.X.X", "10.0.X.X"]
}

variable "grafana_storage_class" {
  description = "Grafana PVC storage class (RWX-capable for 2 replicas; single-replica sites can use a local RWO class)"
  type        = string
  default     = "nfs-client"
}

variable "grafana_replicas" {
  description = "Grafana replica count (2 with RWX storage; 1 on RWO/local-PV sites)"
  type        = number
  default     = 2
}

variable "node_exporter_port" {
  description = "In-cluster node-exporter port (9100 = chart default, rendered only when different — for hosts already serving 9100)"
  type        = number
  default     = 9100
}

variable "pve_hosts" {
  description = "This site's PVE hosts running the native prometheus-pve-exporter (:9221) + node_exporter (:9100). Scraped PER-SITE since 2026-08-26 — each cluster scrapes its OWN hosts (partition-resilient; handover from the NL estate job when GR Prometheus returned, IFRGRSKG01PRD-313). instance = full site-prefixed hostname. Empty list = no PVE hosts at this site."
  type = list(object({
    instance = string
    ip       = string
  }))
  default = []
}

variable "seaweedfs_enabled" {
  description = "Emit the SeaweedFS-specific rules (write path, read canary, write probe, master raft, reconciler dead-man, capacity trend). false where the site has no SeaweedFS (NL/GR since 2026-09-25)."
  type        = bool
  default     = true
}

variable "cnpg_clusters_expected" {
  description = "Emit CnpgMetricsMissing (absent(cnpg_collector_up)). false on a site that runs the CNPG operator but no clusters (NL/GR since the SeaweedFS filer-meta clusters left on 2026-09-25), where the absence is the normal state."
  type        = bool
  default     = true
}
