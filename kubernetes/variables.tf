# =============================================================================
# Root Variables — CANONICAL FILE (byte-identical NL <-> GR, mirror campaign
# 2026-08-16). Union variable set: per-site values come from terraform.tfvars
# (same key set both repos, asserted by the mirror-diff) or from the Atlantis
# TF_VAR_* environment for secrets. Defaults are NL values where a safe
# default makes sense; tokens/CA have no defaults or empty-string "disabled"
# defaults (see each description).
# =============================================================================

# =============================================================================
# Kubernetes Connection (Atlantis env: TF_VAR_k8s_host / _k8s_token / _k8s_ca_cert)
# =============================================================================

variable "k8s_host" {
  description = "Kubernetes API server URL (env-fed; NL https://api-k8s.example.net:6443, GR https://gr-api-k8s.example.net:6443)"
  type        = string
}

variable "k8s_token" {
  description = "Service account token for K8s API"
  type        = string
  sensitive   = true
}

variable "k8s_ca_cert" {
  description = "Cluster CA certificate (base64 encoded)"
  type        = string
  sensitive   = true
}

# =============================================================================
# Site Identity
# =============================================================================

variable "site" {
  description = "Short site tag: \"nl\" or \"gr\". Used in common_labels and as gatus/argocd/monitoring site identity."
  type        = string
  default     = "nl"
}

variable "site_code" {
  description = "Long site code: \"nl\" or \"gr\". Used by thanos/seaweedfs cross-site identity and as monitoring's short cluster label."
  type        = string
  default     = "nl"
}

variable "remote_site_code" {
  description = "The OTHER site's long code (NL passes gr, GR passes nl)"
  type        = string
  default     = "gr"
}

variable "node_region" {
  description = "SeaweedFS/monitoring node region label: \"nl-lei\" or \"gr-skg\""
  type        = string
  default     = "nl-lei"
}

variable "repository_label" {
  description = "Value of the `repository` common label (infrastructure-nl-production / infrastructure-gr-production)"
  type        = string
  default     = "infrastructure-nl-production"
}

# =============================================================================
# Cluster Identity (Cilium)
# =============================================================================

variable "cluster_name" {
  description = "Full kubeadm/Cilium cluster name (nlcl01k8s / grcl01k8s)"
  type        = string
  default     = "nlcl01k8s"
}

variable "cluster_id" {
  description = "Cilium ClusterMesh cluster ID (NL 1, GR 2)"
  type        = number
  default     = 1
}

variable "k8s_api_host" {
  description = "K8s API FQDN for Cilium k8sServiceHost (api-k8s / gr-api-k8s .example.net)"
  type        = string
  default     = "api-k8s.example.net"
}

variable "pod_cidr" {
  description = "Pod CIDR — MUST NOT overlap between sites (NL 10.0.0.0/16, GR 10.1.0.0/16)"
  type        = string
  default     = "10.0.0.0/16"
}

variable "clustermesh_remote_cluster_name" {
  description = "Remote cluster name for ClusterMesh (NL passes grcl01k8s, GR passes nlcl01k8s)"
  type        = string
  default     = "grcl01k8s"
}

variable "clustermesh_remote_endpoint" {
  description = "Remote clustermesh-apiserver endpoint (NL -> GR 10.0.X.X:2379, GR -> NL 10.0.X.X:2379). Ignored when clustermesh_enabled = false (a standalone site passes \"\")."
  type        = string
  default     = "10.0.X.X:2379"
}

variable "clustermesh_enabled" {
  description = "Deploy the Cilium ClusterMesh apiserver + remote-cluster config (NL/GR true — meshed pair; a standalone third site starts false). false omits every clustermesh.* Helm value so the chart runs its standalone defaults."
  type        = bool
  default     = true
}

# =============================================================================
# Cilium BGP - LoadBalancer IP allocation and BGP peering
# =============================================================================

variable "cilium_lb_pool_start" {
  description = "Start IP of Cilium LoadBalancer IP pool"
  type        = string
  default     = "10.0.X.X"
}

variable "cilium_lb_pool_stop" {
  description = "End IP of Cilium LoadBalancer IP pool"
  type        = string
  default     = "10.0.X.X"
}

variable "cilium_local_asn" {
  description = "Local BGP AS number for Kubernetes nodes (same both sites)"
  type        = number
  default     = 65001
}

variable "cilium_peer_asn" {
  description = "BGP peer AS number (ASA firewall; same both sites)"
  type        = number
  default     = 65000
}

variable "cilium_peer_address" {
  description = "BGP peer IP address (ASA firewall on K8s VLAN; NL 10.0.X.X, GR 10.0.X.X)"
  type        = string
  default     = "10.0.X.X"
}

variable "cilium_bgp_enabled" {
  description = "Deploy the Cilium BGP control plane objects (LB-IPAM pool, peer/cluster config, advertisement) and enable bgpControlPlane in Helm (NL/GR true — ASA peering; a site without a BGP peer passes false)."
  type        = bool
  default     = true
}

variable "cilium_max_unavailable" {
  description = "maxUnavailable for the cilium and cilium-envoy DaemonSet rollouts. null = chart default (2). Powered-off nodes count against it: with 2 nodes down the default never updates a live node, so set it to (nodes down + 1)."
  type        = number
  default     = null
}

variable "cilium_mtu" {
  description = "Cilium MTU Helm value (NL/GR 1350 — VXLAN over the site LAN; notrf01 needs 1300 for the overlay path)"
  type        = number
  default     = 1350
}

# =============================================================================
# NFS Storage
# =============================================================================

variable "nfs_server" {
  description = "NFS server IP address (NL 10.0.X.X syno01, GR 10.0.X.X)"
  type        = string
  default     = "10.0.X.X"
}

variable "nfs_path" {
  description = "NFS export path (NL /volume1/k8s, GR /exports/nfs/k8s)"
  type        = string
  default     = "/volume1/k8s"
}

variable "archive_on_delete" {
  description = "nfs-client StorageClass archiveOnDelete parameter. IMMUTABLE on the live SC — NL false, GR true; do NOT \"align\"."
  type        = bool
  default     = false
}

variable "nfs_enabled" {
  description = "Deploy the nfs-provisioner module (NL/GR true — site NAS present; a site without NFS passes false and must supply non-NFS classes wherever nfs-client is used)."
  type        = bool
  default     = true
}

# =============================================================================
# Storage Classes (per-site CSI backend — see site-storage.tf)
# =============================================================================

variable "storage_class_retain" {
  description = "iSCSI Retain-policy class (NL synology-csi-nl-nas01-iscsi-retain, GR iscsi-ssd-retain)"
  type        = string
  default     = "synology-csi-nl-nas01-iscsi-retain"
}

variable "storage_class_delete" {
  description = "iSCSI Delete-policy class (NL synology-csi-nl-nas01-iscsi-delete, GR iscsi-ssd-delete)"
  type        = string
  default     = "synology-csi-nl-nas01-iscsi-delete"
}

variable "prometheus_storage_class" {
  description = "Prometheus PVC class — IMMUTABLE StatefulSet template (NL ...-iscsi-delete, GR iscsi-ssd-retain); MUST match live"
  type        = string
  default     = "synology-csi-nl-nas01-iscsi-delete"
}

variable "alertmanager_storage_class" {
  description = "Alertmanager PVC class — IMMUTABLE StatefulSet template (NL ...-iscsi-delete, GR iscsi-ssd-retain); MUST match live"
  type        = string
  default     = "synology-csi-nl-nas01-iscsi-delete"
}

variable "thanos_storage_class" {
  description = "Thanos store/compactor PVC class — IMMUTABLE StatefulSet template; MUST match live"
  type        = string
  default     = "synology-csi-nl-nas01-iscsi-delete"
}

variable "loki_storage_class" {
  description = "Loki PVC class — IMMUTABLE (live PVC; flipping = STS replace). NL ...-iscsi-delete, GR iscsi-ssd-retain; do NOT \"align\"."
  type        = string
  default     = "synology-csi-nl-nas01-iscsi-delete"
}

# =============================================================================
# External Secrets / OpenBao
# =============================================================================

variable "openbao_address" {
  description = "OpenBao server address (same 5-node raft cluster from both sites)"
  type        = string
  default     = "https://openbao.example.net:8200"
}

variable "openbao_ca_cert" {
  description = "OpenBao CA certificate, base64-encoded PEM. NO default — Atlantis env must export TF_VAR_openbao_ca_cert on BOTH sites."
  type        = string
  sensitive   = true
}

variable "eso_auth_mount_path" {
  description = "OpenBao Kubernetes auth mount path for this cluster (NL kubernetes, GR kubernetes-gr)"
  type        = string
  default     = "kubernetes"
}

# =============================================================================
# Ingress NGINX
# =============================================================================

variable "ingress_default_ssl_certificate" {
  description = "Default SSL certificate for ingress (namespace/secret-name; same value both sites)"
  type        = string
  default     = "cert-manager/wildcard-nuclearlighters-net-tls"
}

# =============================================================================
# cert-manager role gates
# =============================================================================

variable "acme_issuer_enabled" {
  description = "ACME issuer + Certificate resources (NL true — the issuing site; GR false — consumes the NL wildcard via OpenBao). Also gates the gatus and well-known certificates."
  type        = bool
  default     = true
}

variable "install_crds" {
  description = "Let the cert-manager Helm release install CRDs (NL false — pre-installed; GR true)"
  type        = bool
  default     = false
}

# =============================================================================
# GitLab Agent
# =============================================================================

variable "gitlab_agent_k8s_token" {
  description = "GitLab Agent token. NO default (fail-closed) — Atlantis env must export TF_VAR_gitlab_agent_k8s_token on BOTH sites (GR: renamed from TF_VAR_gitlab_agent_token, mirror campaign 2026-08-16)."
  type        = string
  sensitive   = true
}

variable "gitlab_agent_name" {
  description = "GitLab agent name (NL k8s-agent, GR gr-k8s-agent)"
  type        = string
  default     = "k8s-agent"
}

variable "gitlab_kas_address" {
  description = "GitLab KAS (Kubernetes Agent Server) address (NL gitlab., GR gr-gitlab.)"
  type        = string
  default     = "wss://gitlab.example.net/-/kubernetes-agent/"
}

# =============================================================================
# Pod Disruption Budgets
# =============================================================================

variable "metrics_server_selector" {
  description = "PDB selector match_labels for the metrics-server deployment. Since _core/metrics-server (chart 3.14.0) manages it on every site, the label is the chart's app.kubernetes.io/name everywhere."
  type        = map(string)
  default = {
    "app.kubernetes.io/name" = "metrics-server"
  }
}

# =============================================================================
# Service Hostnames (full FQDNs, per site — see terraform.tfvars)
# =============================================================================

variable "hubble_hostname" {
  description = "Hubble UI FQDN"
  type        = string
  default     = "nl-hubble.example.net"
}

variable "dashboard_hostname" {
  description = "Kubernetes Dashboard FQDN"
  type        = string
  default     = "nl-k8s.example.net"
}

variable "argocd_hostname" {
  description = "Argo CD FQDN (NL argocd., GR gr-argocd.)"
  type        = string
  default     = "argocd.example.net"
}

variable "awx_pg_dump_prefix" {
  description = "Directory inside the shared awx-pg-dumps bucket for this site's dumps, with a trailing slash (\"\" = bucket root, NL). Two sites on the same prefix overwrite and prune each other's dumps."
  type        = string
  default     = ""

  validation {
    condition     = var.awx_pg_dump_prefix == "" || can(regex("^[a-z0-9-]+/$", var.awx_pg_dump_prefix))
    error_message = "awx_pg_dump_prefix must be empty or a single directory with a trailing slash."
  }
}

variable "awx_hostname" {
  description = "AWX web FQDN — CSRF_TRUSTED_ORIGINS and (when enabled) the ingress host"
  type        = string
  default     = "awx.example.net"
}

variable "prometheus_hostname" {
  description = "Prometheus FQDN (feeds both the monitoring ingress and gatus checks)"
  type        = string
  default     = "nl-prometheus.example.net"
}

variable "grafana_hostname" {
  description = "Grafana FQDN (NL grafana., GR gr-grafana.)"
  type        = string
  default     = "grafana.example.net"
}

variable "goldpinger_hostname" {
  description = "Goldpinger FQDN"
  type        = string
  default     = "goldpinger.example.net"
}

variable "thanos_query_hostname" {
  description = "Thanos Query FQDN"
  type        = string
  default     = "nl-thanos.example.net"
}

variable "seaweedfs_master_hostname" {
  description = "SeaweedFS master UI FQDN"
  type        = string
  default     = "nl-seaweedfs.example.net"
}

variable "s3_hostname" {
  description = "SeaweedFS S3 FQDN (NL nl-s3., GR gr-s3.)"
  type        = string
  default     = "nl-s3.example.net"
}

variable "gatus_hostname" {
  description = "Gatus status page FQDN"
  type        = string
  default     = "nl-gatus.example.net"
}

# =============================================================================
# Monitoring
# =============================================================================

variable "prometheus_storage_size" {
  description = "Prometheus PVC size"
  type        = string
  default     = "200Gi"
}

variable "grafana_storage_size" {
  description = "Grafana PVC size"
  type        = string
  default     = "20Gi"
}

variable "snmp_community" {
  description = "SNMP community string for ASA firewalls (terraform.tfvars)"
  type        = string
  sensitive   = true
}

variable "alert_webhook_url" {
  description = "n8n Prometheus alert receiver webhook (NL .../prometheus-alert, GR .../prometheus-alert-gr)"
  type        = string
  default     = "https://n8n.example.net/webhook/prometheus-alert"
}

variable "paging_bridge_url" {
  description = "Paging bridge /alert URL (ntfy push + ULTRA-only SMS; NL http://10.0.X.X:9106/alert, GR http://10.0.X.X:9106/alert, NO -> NL over the overlay). Feeds the monitoring module (page-tier1 + page-heartbeat)."
  type        = string
  default     = "http://10.0.X.X:9106/alert"
}

variable "tg_webhook_url" {
  description = "TerritoryGrounder alert-ingest webhook. TG is a single NL-estate instance — GR passes \"\"."
  type        = string
  default     = "https://territory-grounder.example.net/api/v1/ingest/prometheus-alertmanager"
}

variable "wal_healer_webhook_url" {
  description = "n8n Prometheus WAL-healer webhook (NL \"\" — disabled; GR .../prometheus-wal-healer-gr)"
  type        = string
  default     = ""
}

variable "bgpalerter_enabled" {
  description = "Run BGPalerter on this cluster. Exactly ONE site (NL) should: every site watches the same prefix via the same global feed and mails the same address, so additional copies only multiply notifications. Same single-site rule as estate_scrape_enabled."
  type        = bool
  default     = true
}

variable "loki_ruler_enabled" {
  description = "Enable the Loki ruler (log-based alerting) on this cluster. Independent of internet exposure: NL is the estate's alerting hub and had no log-based alerting at all before 2026-09-20. See namespaces/logging/variables.tf - the matching egress rule is load-bearing."
  type        = bool
  default     = false
}

variable "node_root_floor_alert_enabled" {
  description = "Emit NodeRootFilesystemBelowStorageFloor. Only meaningful on LocalPV-backed sites where the node ROOT filesystem is the storage floor (notrf01). See namespaces/monitoring/variables.tf for why NL/GR keep it off."
  type        = bool
  default     = false
}

variable "node_root_floor_threshold" {
  description = "Free-fraction threshold for NodeRootFilesystemBelowStorageFloor. See namespaces/monitoring/variables.tf."
  type        = string
  default     = "0.22"
}

variable "modsecurity_rule_engine" {
  description = "ModSecurity mode for this cluster's ingress: DetectionOnly (log) or On (BLOCK). See _core/ingress-nginx/variables.tf. ⚠ Do not flip to On without explicit operator instruction (root CLAUDE.md, Things to Never Do)."
  type        = string
  default     = "DetectionOnly"
}

variable "modsecurity_extra_rules" {
  description = "Extra SecRule lines appended to this cluster's ModSecurity snippet. Keep EMPTY where the engine is DetectionOnly. See _core/ingress-nginx/variables.tf."
  type        = string
  default     = ""
}

variable "internal_ca_enabled" {
  description = "Create the self-signed internal CA for cluster-internal TLS. Enable only where a consumer exists (today: meshsat-hub NATS on notrf01). See _core/cert-manager/variables.tf."
  type        = bool
  default     = false
}

variable "kyverno_enabled" {
  description = "Run Kyverno on this cluster. Enabled on all three from 2026-09-20: it governs WHAT RUNS rather than who connects, so internet exposure is nearly irrelevant to its value, and by supply-chain surface NL is if anything the worse cluster (ArgoCD, AWX and ~20 Helm charts). Workload admission webhooks are failurePolicy=Ignore, so a Kyverno outage cannot block API writes."
  type        = bool
  default     = false
}

variable "kyverno_verify_images_enabled" {
  description = "Also create the cosign image-verification policy, the module's only Enforce rule. notrf01 only; see _core/kyverno/variables.tf."
  type        = bool
  default     = false
}

variable "estate_scrape_enabled" {
  description = "Run the estate-wide scrape jobs (exactly ONE Prometheus may — NL true, GR false; see scrape-estate.tf)"
  type        = bool
  default     = true
}

variable "asa_snmp_enabled" {
  description = "Deploy the ASA SNMP exporter (config map, deployment, service, ServiceMonitor) and the snmp-asa scrape job (NL/GR true — one ASA per site; a site without an ASA passes false)."
  type        = bool
  default     = true
}

variable "snmp_asa_target" {
  description = "SNMP exporter target ASA (NL 10.0.X.X, GR 10.0.X.X)"
  type        = string
  default     = "10.0.X.X"
}

variable "snmp_asa_device" {
  description = "SNMP exporter device label (nlfw01 / grfw01)"
  type        = string
  default     = "nlfw01"
}

variable "snmp_syno_target" {
  description = "Local-site Synology NAS SNMP target IP (IFRNLLEI01PRD-2605). Empty = site has no NAS; the snmp-syno scrape job is not emitted."
  type        = string
  default     = ""
}

variable "snmp_syno_community" {
  description = "SNMP community for the local-site NAS (differs from the ASA community)."
  type        = string
  sensitive   = true
  default     = ""
}

variable "etcd_endpoints" {
  description = "Control-plane node IPs for the kubeEtcd scrape (client port :2379, mTLS)"
  type        = list(string)
  default     = ["10.0.X.X", "10.0.X.X", "10.0.X.X"]
}

variable "frr_route_reflector_targets" {
  description = "FRR exporter targets for route reflector VMs (NL scrapes all four DMZ FRRs; GR only its own pair)"
  type        = list(string)
  default = [
    "10.0.X.X:9342", # NL-FRR01 (DMZ)
    "10.0.X.X:9342", # NL-FRR02 (DMZ)
    "10.0.X.X:9342",  # GR-FRR01 (DMZ)
    "10.0.X.X:9342",  # GR-FRR02 (DMZ)
  ]
}

variable "frr_edge_targets" {
  description = "FRR exporter targets for edge nodes (NL: CH/NO/TX; GR: CH/NO)"
  type        = list(string)
  default = [
    "10.255.2.11:9342", # CH Edge
    "10.255.3.11:9342", # NO Edge
    "10.255.6.11:9342", # TX Edge
  ]
}

variable "ipsec_edge_targets" {
  description = "IPsec exporter targets for edge nodes (NL: CH/NO/TX; GR: CH/NO)"
  type        = list(string)
  default = [
    "10.255.2.11:9536", # CH Edge
    "10.255.3.11:9536", # NO Edge
    "10.255.6.11:9536", # TX Edge
  ]
}

variable "thanos_bucket_name" {
  description = "Thanos S3 bucket (thanos-nl / thanos-gr)"
  type        = string
  default     = "thanos-nl"
}

variable "thanos_remote_store_endpoint" {
  description = "Remote site's thanos-store dnssrv endpoint (via ClusterMesh). Ignored when thanos_remote_enabled = false."
  type        = string
  default     = "dnssrv+_grpc._tcp.thanos-store-gr.monitoring.svc.cluster.local"
}

variable "thanos_remote_sidecar_endpoint" {
  description = "Remote site's thanos-sidecar dnssrv endpoint (via ClusterMesh). Ignored when thanos_remote_enabled = false."
  type        = string
  default     = "dnssrv+_grpc._tcp.thanos-sidecar-gr.monitoring.svc.cluster.local"
}

variable "thanos_remote_enabled" {
  description = "Add the remote site's Thanos store + sidecar endpoints to Thanos Query (NL/GR true — cross-site federation via ClusterMesh; a site without ClusterMesh passes false and queries only its own components)."
  type        = bool
  default     = true
}

variable "alertmanager_storage_size" {
  description = "Alertmanager PVC size (StatefulSet volumeClaimTemplate — immutable live; keep matching the deployed value)"
  type        = string
  default     = "10Gi"
}

variable "thanos_store_storage_size" {
  description = "Thanos Store Gateway cache PVC size (StatefulSet volumeClaimTemplate — immutable live; keep matching the deployed value)"
  type        = string
  default     = "20Gi"
}

variable "thanos_compactor_storage_size" {
  description = "Thanos Compactor working-dir PVC size (StatefulSet volumeClaimTemplate — immutable live; keep matching the deployed value)"
  type        = string
  default     = "50Gi"
}

variable "thanos_compactor_replicas" {
  description = "Thanos Compactor replicas - 0 (parked) or 1 only (no HA). GR parks it at 0: compactor backlog churn on the gr-pve01 rpool (all 6 GR k8s VMs live there) starves etcd - IFRGRSKG01PRD-313; re-enable only in a watched window with apiserver restart counts as the canary."
  type        = number
  default     = 1
}

# Thanos bucket retention, per resolution tier. Site-tunable since 2026-08-27: the
# defaults below are NL-sized and were previously unreachable from the root, so every
# site inherited a year of 1h data. On notrf01 that is unaffordable - OS, containers and
# every PV share one 160G root disk, and thanos block growth (~3.8 GB/day) drove the node
# past kubelet's evictionHard imagefs.available<15%, tainting it and making every
# LocalPV-pinned pod on it unschedulable. Defaults preserve NL/GR behaviour exactly.
variable "thanos_retention_raw" {
  description = "Thanos retention for raw-resolution blocks"
  type        = string
  default     = "30d"
}

variable "thanos_retention_5m" {
  description = "Thanos retention for 5-minute downsampled blocks"
  type        = string
  default     = "120d"
}

variable "thanos_retention_1h" {
  description = "Thanos retention for 1-hour downsampled blocks"
  type        = string
  default     = "365d"
}

variable "thanos_delete_delay" {
  description = "Thanos compactor delete-delay (see the monitoring module variable of the same name)"
  type        = string
  default     = "48h"
}

variable "prometheus_remote_write_url" {
  description = "Prometheus remote_write target URL. \"\" (default) = no remoteWrite key rendered at all — today's NL/GR behavior. A satellite site (notrf01) sets its hub receiver URL here."
  type        = string
  default     = ""
}

variable "prometheus_remote_write_receiver_enabled" {
  description = "Enable Prometheus's remote-write receiver endpoint (prometheusSpec.enableRemoteWriteReceiver). false (default) omits the key entirely — today's behavior; NL flips true to receive notrf01's remote_write stream."
  type        = bool
  default     = false
}

# =============================================================================
# Logging (Loki + Promtail)
# =============================================================================

variable "loki_storage_size" {
  description = "Loki WAL/cache PVC size"
  type        = string
  default     = "100Gi"
}

variable "loki_retention_days" {
  description = "Log retention in days"
  type        = number
  default     = 30
}

variable "loki_s3_endpoint" {
  description = "S3 endpoint for Loki S3 storage (cluster-local; same both sites)"
  type        = string
  default     = "seaweedfs-s3.seaweedfs.svc.cluster.local:8333"
}

variable "loki_s3_bucket" {
  description = "S3 bucket for Loki (NL loki, GR loki-gr)"
  type        = string
  default     = "loki"
}

variable "promtail_syslog_port" {
  description = "Promtail syslog receiver port"
  type        = number
  default     = 1514
}

variable "promtail_syslog_lb_ip" {
  description = "LoadBalancer IP for Promtail syslog receiver (NL 10.0.X.X, GR 10.0.X.X)"
  type        = string
  default     = "10.0.X.X"
}

# =============================================================================
# SeaweedFS
# =============================================================================

variable "seaweedfs_vacuum_garbage_threshold" {
  description = "Per-site seaweedfs vacuum/GC garbage threshold. See namespaces/seaweedfs/variables.tf: MEASURE before changing it, a threshold above the steady-state garbage ratio is an off switch rather than a throttle."
  type        = string
  default     = "0.10"
}

variable "temporary_overrides" {
  description = "Below-standard settings registered as temporary, {name = \"YYYY-MM-DD\"} (IFRNLLEI01PRD-2850). Required by the k8s/tests/lint_temporary_overrides.py CI lint for any value below standard; TemporaryOverrideExpired pages after the date. `{}` when nothing is overridden."
  type        = map(string)
  default     = {}
}

variable "seaweedfs_bucket_quotas_mb" {
  description = "Per-bucket SeaweedFS quotas (MiB of LIVE single-copy data), reconciled hourly by the seaweedfs-reconciler: the bulkhead that stops one runaway tenant filling the store (IFRNLLEI01PRD-2850). ONLY buckets excluded from filer.sync: an over-quota bucket gets a read-only path rule, which must never stall cross-site replication. Size above steady state + the largest compaction burst + 2 days of ingest; SeaweedFSBucketQuotaNearFull pages at 85 %."
  type        = map(number)
  default     = {}
}

variable "seaweedfs_vacuum_schedule" {
  description = "Cron schedule of the seaweedfs-reconciler (hourly at every site since IFRNLLEI01PRD-2850); see namespaces/seaweedfs/variables.tf."
  type        = string
  default     = "17 * * * *"
}

variable "seaweedfs_tolerate_disk_pressure" {
  description = "Tolerate node.kubernetes.io/disk-pressure on the seaweedfs and CNPG filer-meta pods. Only meaningful on NODE-PINNED storage (notrf01 local-hostpath); NL/GR use network-attached iSCSI. See namespaces/seaweedfs/variables.tf."
  type        = bool
  default     = false
}

variable "cnpg_clusters_expected" {
  description = "Whether CNPG clusters are expected on this site (CnpgMetricsMissing fires on their absence). false on NL/GR since 2026-09-25: the operator stays, the filer-meta clusters are gone."
  type        = bool
  default     = true
}

variable "seaweedfs_enabled" {
  description = "Run the site's own SeaweedFS object store (namespace seaweedfs, its filer-meta CNPG cluster, reconciler, read canary, write probe, the SeaweedFS-specific alert rules and Gatus checks). false on NL and GR since 2026-09-25 (retired for Hetzner behind the crypt gateway, IFRNLLEI01PRD-2887); true on notrf01."
  type        = bool
  default     = true
}

variable "seaweedfs_chart_version" {
  description = "SeaweedFS Helm chart version"
  type        = string
  default     = "4.0.401"
}

variable "seaweedfs_image_version" {
  description = "SeaweedFS container image version (filer.sync; keep in lockstep with seaweedfs_chart_version)"
  type        = string
  default     = "4.01"
}

variable "seaweedfs_filer_store" {
  description = "Filer metadata store: leveldb2 (embedded) or postgres2 (shared CNPG) — IFRNLLEI01PRD-2605"
  type        = string
  default     = "leveldb2"
}

variable "seaweedfs_filer_meta_db_enabled" {
  description = "Create the seaweedfs-filer-meta CNPG cluster (needs cnpg_enabled; enable before flipping the store)"
  type        = bool
  default     = false
}

variable "seaweedfs_filer_meta_backup_endpoint" {
  description = "S3 endpoint for filer-meta barman backups — the OTHER site's S3; empty disables"
  type        = string
  default     = ""
}

variable "seaweedfs_canary_s3_endpoint" {
  description = "S3 endpoint the seaweedfs read canary exercises (site consumer path) — IFRNLLEI01PRD-2605"
  type        = string
  default     = "http://seaweedfs-s3.seaweedfs.svc.cluster.local:8333"
}

variable "seaweedfs_filer_meta_backup_bucket" {
  description = "Bucket for filer-meta barman base+WAL on the cross-site endpoint"
  type        = string
  default     = ""
}

variable "seaweedfs_volume_storage_size" {
  description = "Storage size per volume server (NL 1000Gi, GR 500Gi)"
  type        = string
  default     = "1000Gi"
}

# Operational lever — see namespaces/seaweedfs/variables.tf for the full rationale.
# Below this free-space percentage a volume server marks all volumes read-only AND
# refuses compaction, which is self-deadlocking (IFRNLLEI01PRD-2052).
variable "seaweedfs_volume_min_free_space_percent" {
  description = "SeaweedFS volume server minFreeSpacePercent"
  type        = number
  default     = 5
}

variable "seaweedfs_volume_size_limit_mb" {
  description = "SeaweedFS master -volumeSizeLimitMB (chart default 1000; NL 8000 so slots stop being the ceiling, IFRNLLEI01PRD-2850)"
  type        = number
  default     = 1000
}

variable "seaweedfs_volume_compaction_mbps" {
  description = "SeaweedFS volume server -compactionMBps (vacuum throttle; default 50, NL 200, IFRNLLEI01PRD-2850)"
  type        = number
  default     = 50
}

variable "seaweedfs_volume_max_volumes" {
  description = "SeaweedFS volume server -max volume slots per dataDir (0 = auto from disk space; NL pins 1400 - auto froze at 1028 while the disk had 441G free, IFRNLLEI01PRD-2605)"
  type        = number
  default     = 0
}

variable "seaweedfs_master_storage_size" {
  description = "Storage size for master metadata"
  type        = string
  default     = "10Gi"
}

variable "seaweedfs_filer_storage_size" {
  description = "Storage size for filer metadata"
  type        = string
  default     = "20Gi"
}

variable "enable_cross_site_replication" {
  description = "Run the bidirectional filer.sync deployment (NL true — the single sync runner; GR false)"
  type        = bool
  default     = true
}

variable "filer_sync_a_from_ts_ms" {
  description = "filer.sync b->a resume floor, ms epoch (see the flag-semantics note in main.tf). NL 1777991510258; GR 0."
  type        = number
  default     = 1777991510258
}

variable "filer_sync_b_from_ts_ms" {
  description = "filer.sync a->b resume floor, ms epoch (see the flag-semantics note in main.tf). NL 1777991510258; GR 0."
  type        = number
  default     = 1777991510258
}

# =============================================================================
# Argo CD
# =============================================================================

variable "argocd_chart_version" {
  description = "Argo CD Helm chart version"
  type        = string
  default     = "7.7.10"
}

variable "argocd_nodeport" {
  description = "NodePort for Argo CD HTTPS access"
  type        = number
  default     = 30085
}

variable "argocd_ingress_enabled" {
  description = "Enable ingress for Argo CD"
  type        = bool
  default     = true
}

variable "argocd_insecure_mode" {
  description = "Run Argo CD server in insecure mode"
  type        = bool
  default     = false
}

variable "argocd_server_replicas" {
  description = "Number of Argo CD server replicas (NL 2, GR 1 — DR site)"
  type        = number
  default     = 2
}

variable "argocd_repo_server_replicas" {
  description = "Number of Argo CD repo server replicas (NL 2, GR 1 — DR site)"
  type        = number
  default     = 2
}

variable "argocd_notifications_enabled" {
  description = "Enable Argo CD notifications controller (NL true, GR false)"
  type        = bool
  default     = true
}

variable "argocd_notification_prefix" {
  description = "Prefix for Matrix notification messages (NL [ArgoCD], GR [ArgoCD-GR])"
  type        = string
  default     = "[ArgoCD]"
}

variable "argocd_dex_enabled" {
  description = "Enable Dex for SSO integration"
  type        = bool
  default     = false
}

variable "argocd_repositories" {
  description = "Git repositories for Argo CD to manage"
  type        = map(any)
  default     = {}
}

variable "argocd_ssh_known_hosts" {
  description = "SSH known hosts for Git repositories"
  type        = string
  default     = ""
}

variable "argocd_matrix_token" {
  description = "Matrix bot access token for Argo CD notifications webhook (env-fed on NL; \"\" = disabled)"
  type        = string
  sensitive   = true
  default     = ""
}

variable "argocd_repo_credentials" {
  description = "Repository-credential ExternalSecrets passed to the argocd module (map key = live Secret name — do not rename). NL 1 entry, GR 3 (its own gr-gitlab repos)."
  type = map(object({
    openbao_path = string
    url_override = optional(string)
  }))
  default = {
    "gitlab-repo-creds" = {
      openbao_path = "k8s/argocd/gitlab-repo-creds"
    }
  }
}

# =============================================================================
# AWX
# =============================================================================

variable "awx_enabled" {
  description = "Deploy the AWX namespace module (NL/GR true; a site without AWX passes false)."
  type        = bool
  default     = true
}

variable "cnpg_enabled" {
  description = "Deploy the CloudNativePG operator (DB tier). notrf01 true (omoikane); NL/GR false."
  type        = bool
  default     = false
}

variable "cnpg_service_monitor_enabled" {
  description = "Enable the CNPG PodMonitor (requires the kube-prometheus PodMonitor CRD)."
  type        = bool
  default     = true
}

variable "awx_postgres_storage_size" {
  description = "AWX PostgreSQL PVC size"
  type        = string
  default     = "50Gi"
}

variable "awx_projects_storage_size" {
  description = "AWX Projects PVC size (NFS RWX)"
  type        = string
  default     = "50Gi"
}

variable "awx_projects_nfs_subpath" {
  description = "Subdirectory under nfs_path holding AWX projects. Asymmetric by history (NL projects, GR awx-projects) — renaming the live NFS dir would orphan project data."
  type        = string
  default     = "projects"
}

variable "awx_ingress_enabled" {
  description = "Create an ingress-nginx Ingress for AWX (GR true; NL false — NodePort/NPM only)"
  type        = bool
  default     = false
}

variable "awx_postgres_storage_class" {
  description = "Storage class for the AWX PostgreSQL PVC (NL syno retain class, GR iscsi-ssd-retain)"
  type        = string
  default     = "synology-csi-nl-nas01-iscsi-retain"
}

variable "awx_postgres_volume_name" {
  description = "Pre-existing PV to statically bind the AWX PostgreSQL PVC to (NL: imported 2024-11-27 CSI-migration PV). \"\" = dynamic provisioning (GR)."
  type        = string
  default     = "pvc-096c2a77-83f8-4472-9c6a-d05354db188b"
}

# =============================================================================
# Gatus
# =============================================================================

variable "site_name" {
  description = "Human site name on the Gatus page (Netherlands / Greece)"
  type        = string
  default     = "Netherlands"
}

variable "timezone" {
  description = "Site timezone (Europe/Amsterdam / Europe/Athens)"
  type        = string
  default     = "Europe/Amsterdam"
}

variable "expected_frr_bgp_sessions" {
  description = "Gatus threshold: minimum established FRR BGP sessions (NL 35, GR 12)"
  type        = number
  default     = 35
}

variable "expected_cilium_bgp_sessions" {
  description = "Gatus threshold: minimum established Cilium BGP sessions (NL 4, GR 3, NO 0 = row off)"
  type        = number
  default     = 4
}

variable "prometheus_query_url" {
  description = "Gatus: base URL of this site's Prometheus API when it is not https://<prometheus_hostname> (NO: the edge relay on :8443). Empty = derive it."
  type        = string
  default     = ""
}

variable "expected_ipsec_tunnels" {
  description = "Gatus threshold: minimum mesh IPsec legs with an installed child SA in this site's own Prometheus (NL 70 of 72, NO 46 of 48, GR 0 = row off: GR scrapes no edge host)"
  type        = number
  default     = 0
}

variable "gatus_tls_secret_name" {
  description = "TLS secret for the Gatus ingress (NL gatus-tls via ACME; GR the shared wildcard-nuclearlighters-net-tls)"
  type        = string
  default     = "gatus-tls"
}


variable "haproxy_stats_auth" {
  description = "Base64 encoded HAProxy stats authentication (user:pass) for the Gatus edge checks"
  type        = string
  default     = ""
  sensitive   = true
}

# Gatus paging — native ntfy provider (2026-08-25 cutover; replaced the Twilio
# custom provider of IFRNLLEI01PRD-802). Values come from TF_VAR_gatus_ntfy_* in
# the NL Atlantis env (/srv/atlantis/ntfy.env) + OpenBao ci/gatus-ntfy for the
# drift-CI; GR/NO leave them empty (alerting = null, deliberately silent).
variable "gatus_ntfy_url" {
  description = "ntfy server URL for Gatus alerting (NL LAN: http://10.0.X.X:8880 — the Matrix-stack ntfy on nl-matrix01)."
  type        = string
  default     = ""
}
variable "gatus_ntfy_topic" {
  description = "ntfy topic for Gatus alerts (alrt-tier1)."
  type        = string
  default     = ""
}
variable "gatus_ntfy_token" {
  description = "ntfy access token for user alerts-pub (write-only on alrt-*). Same value as NTFY_TOKEN in claude-gateway/.env."
  type        = string
  default     = ""
  sensitive   = true
}

# =============================================================================
# Synology CSI - nl-nas01 (DS1621+)
# Consumed ONLY by NL's site-storage.tf (module "nl-nas01_csi").
# Declared in both repos so variables.tf stays byte-identical; unused on GR.
# =============================================================================

variable "nl-nas01_csi_host" {
  description = "Synology NAS IP address for CSI driver (NL only)"
  type        = string
  default     = "10.0.X.X"
}

variable "nl-nas01_csi_username" {
  description = "Synology DSM username for CSI (NL only; env-fed — \"\" only on GR where it is unused)"
  type        = string
  sensitive   = true
  default     = ""
}

variable "nl-nas01_csi_password" {
  description = "Synology DSM password for CSI (NL only; env-fed — \"\" only on GR where it is unused)"
  type        = string
  sensitive   = true
  default     = ""
}

variable "nl-nas01_csi_volume_path" {
  description = "Synology volume path for LUNs (NL only)"
  type        = string
  default     = "/volume1"
}

variable "nl-nas01_csi_chart_version" {
  description = "Synology CSI Helm chart version (NL only)"
  type        = string
  default     = "0.10.1"
}

# =============================================================================
# Democratic CSI - iSCSI Storage
# Consumed ONLY by GR's site-storage.tf (module "democratic_csi").
# Declared in both repos so variables.tf stays byte-identical; unused on NL.
# =============================================================================

variable "iscsi_portal" {
  description = "iSCSI target portal address (GR only)"
  type        = string
  default     = "10.0.X.X:3260"
}

variable "iscsi_target_iqn" {
  description = "iSCSI target IQN prefix (GR only)"
  type        = string
  default     = "iqn.2024-12.net.nuclearlighters"
}

variable "democratic_csi_ssh_host" {
  description = "SSH host for democratic-csi ZFS management (GR only)"
  type        = string
  default     = "10.0.X.X"
}

variable "democratic_csi_ssh_username" {
  description = "SSH username for democratic-csi (GR only)"
  type        = string
  default     = "root"
}

variable "democratic_csi_ssh_private_key" {
  description = "SSH private key for democratic-csi (GR only; env-fed TF_VAR_democratic_csi_ssh_private_key — \"\" only on NL where it is unused)"
  type        = string
  sensitive   = true
  default     = ""
}

variable "democratic_csi_zfs_dataset_parent" {
  description = "ZFS dataset parent path (GR only)"
  type        = string
  default     = "ssd-pool/k8s-iscsi"
}

# =============================================================================
# OpenEBS LocalPV - hostpath storage
# Consumed ONLY by notrf01's site-storage.tf (module "openebs_localpv").
# Declared in all repos so variables.tf stays byte-identical; unused on NL/GR.
# =============================================================================

variable "openebs_localpv_chart_version" {
  description = "openebs/localpv-provisioner Helm chart version (notrf01 only; 4.5.1 = latest stable per the dynamic-localpv-provisioner repo index, verified 2026-08-17)"
  type        = string
  default     = "4.5.1"
}

variable "openebs_localpv_base_path" {
  description = "Host base path for OpenEBS LocalPV hostpath volumes (notrf01 only — 160G shared roots)"
  type        = string
  default     = "/var/openebs/local"
}

variable "cilium_devices" {
  description = "Cilium devices override for loopback-node-IP sites (\"\" = auto-detect)"
  type        = string
  default     = ""
}

variable "cilium_direct_routing_device" {
  description = "Cilium directRoutingDevice override (\"\" = auto)"
  type        = string
  default     = ""
}

variable "cilium_lb_ipam_enabled" {
  description = "LB-IPAM pool gate (assignment; BGP advertisement is cilium_bgp_enabled)"
  type        = bool
  default     = true
}

variable "spire_storage_class" {
  description = "Storage class for SPIRE server data (site CSI-dependent)"
  type        = string
  default     = "nfs-client"
}

variable "grafana_storage_class" {
  description = "Grafana PVC storage class"
  type        = string
  default     = "nfs-client"
}

variable "grafana_replicas" {
  description = "Grafana replica count"
  type        = number
  default     = 2
}

variable "node_exporter_port" {
  description = "In-cluster node-exporter port (host-exporter collision avoidance)"
  type        = number
  default     = 9100
}

variable "ingress_csp_header" {
  description = "Content-Security-Policy for ingress-nginx addHeaders; empty = header omitted (site apps own their CSP)."
  type        = string
  default     = "default-src 'self'; script-src 'self' 'unsafe-inline' 'unsafe-eval'; style-src 'self' 'unsafe-inline'; img-src 'self' data: https:; font-src 'self' data:; connect-src 'self' wss:; frame-ancestors 'self' https://matrix.example.net vector://vector; base-uri 'self'; form-action 'self';"
}

variable "pve_hosts" {
  description = "This site's PVE hosts running the native prometheus-pve-exporter (:9221) + node_exporter (:9100). Scraped PER-SITE since 2026-08-26 — each cluster scrapes its OWN hosts (partition-resilient; handover from the NL estate job when GR Prometheus returned, IFRGRSKG01PRD-313). instance = full site-prefixed hostname. Empty list = no PVE hosts at this site."
  type = list(object({
    instance = string
    ip       = string
  }))
  default = []
}

variable "node_zones" {
  description = "This site's failure-domain map: node name -> topology.kubernetes.io/zone value, consumed by node-zones.tf. Node names must match `kubectl get nodes` exactly — a name that does not exist fails the apply rather than being skipped, which is deliberate. An EMPTY map labels nothing, and an unlabelled cluster is a single zone as far as kube-scheduler is concerned: every topology spread constraint in it silently becomes a no-op. Empty is therefore a statement that this site has not surveyed its own topology yet, not a neutral default."
  type        = map(string)
  default     = {}
}

variable "node_zone_basis" {
  description = "One sentence naming what the boundary in node_zones physically IS — rack, PSU, upstream gateway, hypervisor — written onto every zoned node as the annotation infra.example.net/zone-basis. Empty writes no annotation. Required in spirit whenever node_zones is non-empty: a zone name nobody can trace back to shared hardware is a claim the scheduler acts on and no reviewer can check."
  type        = string
  default     = ""
}

# -----------------------------------------------------------------------------
# Backup gateway (namespaces/backup-gateway, IFRNLLEI01PRD-2850)
# -----------------------------------------------------------------------------
variable "backup_gateway_enabled" {
  description = "Run the rclone crypt gateway to Hetzner Object Storage on this site. Every S3 consumer that leaves the estate must go through it (the rule: nothing reaches Hetzner unencrypted; one Hetzner credential, held only by the gateway)."
  type        = bool
  default     = false
}

variable "backup_gateway_replicas" {
  description = "Gateway replicas (stateless). 2 on production sites; 1 where the cluster is deliberately kept small."
  type        = number
  default     = 2
}

variable "backup_gateway_allowed_namespaces" {
  description = "Namespaces whose pods may reach the gateway on 8080. Every consumer must be listed here (network policy); see the new-consumer checklist in namespaces/backup-gateway/main.tf."
  type        = list(string)
  default     = ["velero", "monitoring", "logging", "seaweedfs"]
}

variable "backup_gateway_allow_host_ingress" {
  description = "Admit the nodes' host namespace (Cilium host + remote-node entities) to the gateway on 8080. Only for a site with a host-level consumer (notrf01: etcd-snapshot-ship.sh on the control-plane hosts reaches the Service ClusterIP)."
  type        = bool
  default     = false
}

variable "thanos_s3_endpoint" {
  description = "S3 endpoint for the Thanos object store (host:port, no scheme; objstore.yml sets insecure=true). Default = the cluster-local SeaweedFS; NL/NO point it at the backup gateway (rclone crypt -> Hetzner) since 2026-09-23 (IFRNLLEI01PRD-2850)."
  type        = string
  default     = "seaweedfs-s3.seaweedfs.svc.cluster.local:8333"
}

variable "thanos_s3_secret_path" {
  description = "OpenBao KV path with access_key/secret_key for the Thanos object store. k8s/thanos/s3-credentials for SeaweedFS; k8s/backup-gateway/auth for the gateway."
  type        = string
  default     = "k8s/thanos/s3-credentials"
}

variable "loki_s3_secret_path" {
  description = "OpenBao KV path with Loki's primary store credentials (ci/loki for SeaweedFS, k8s/backup-gateway/auth for the crypt gateway)"
  type        = string
  default     = "ci/loki"
}

variable "loki_s3_secret_access_key_property" {
  type    = string
  default = "s3_access_key"
}

variable "loki_s3_secret_secret_key_property" {
  type    = string
  default = "s3_secret_key"
}

variable "loki_s3_legacy_secret_path" {
  description = "OpenBao path of the key pair Loki's `legacy` store uses (ci/loki for the old SeaweedFS; k8s/backup-gateway/auth once loki_s3_legacy_endpoint is the gateway)"
  type        = string
  default     = "ci/loki"
}

variable "loki_s3_legacy_secret_access_key_property" {
  description = "Property of loki_s3_legacy_secret_path holding the access key"
  type        = string
  default     = "s3_access_key"
}

variable "loki_s3_legacy_secret_secret_key_property" {
  description = "Property of loki_s3_legacy_secret_path holding the secret key"
  type        = string
  default     = "s3_secret_key"
}

variable "loki_s3_legacy_endpoint" {
  description = "Endpoint of Loki's `legacy` named store (chunks written before loki_s3_cutover_date)"
  type        = string
  default     = "seaweedfs-s3.seaweedfs.svc.cluster.local:8333"
}

variable "loki_s3_cutover_date" {
  description = "UTC day from which Loki writes to the gateway store; empty = no cut-over (single store). IFRNLLEI01PRD-2850."
  type        = string
  default     = ""
}

