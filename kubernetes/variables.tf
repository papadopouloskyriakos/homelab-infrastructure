# =============================================================================
# Kubernetes Connection
# =============================================================================

variable "k8s_host" {
  description = "Kubernetes API server URL"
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
# NFS Storage - Changed to NFS VLAN
# =============================================================================

variable "nfs_server" {
  description = "NFS server IP address"
  type        = string
  default     = "10.0.X.X"
}

variable "nfs_path" {
  description = "NFS export path"
  type        = string
  default     = "/volume1/k8s"
}

# =============================================================================
# Monitoring
# =============================================================================

variable "prometheus_retention" {
  description = "Prometheus data retention period"
  type        = string
  default     = "1095d"
}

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

# =============================================================================
# GitLab
# =============================================================================

variable "gitlab_url" {
  description = "GitLab instance URL"
  type        = string
  default     = "https://gitlab.example.net"
}

variable "gitlab_runner_token" {
  description = "GitLab Runner registration token"
  type        = string
  sensitive   = true
  default     = ""
}

variable "gitlab_agent_k8s_token" {
  description = "GitLab Agent token for k8s-agent"
  type        = string
  sensitive   = true
  default     = ""
}

# =============================================================================
# AWX
# =============================================================================

variable "awx_postgres_storage_size" {
  description = "AWX PostgreSQL PVC size"
  type        = string
  default     = "50Gi"
}

variable "awx_projects_storage_size" {
  description = "AWX Projects PVC size"
  type        = string
  default     = "50Gi"
}

# =============================================================================
# Domain
# =============================================================================

variable "domain" {
  description = "Base domain for ingress hostnames"
  type        = string
  default     = "example.net"
}

# =============================================================================
# MinIO
# =============================================================================

variable "minio_root_user" {
  description = "MinIO root username"
  type        = string
  default     = "admin"
  sensitive   = true
}

variable "minio_root_password" {
  description = "MinIO root password"
  type        = string
  sensitive   = true
}

variable "minio_storage_size" {
  description = "MinIO storage size"
  type        = string
  default     = "1Ti"
}

variable "minio_version" {
  description = "MinIO Docker image version"
  type        = string
  default     = "RELEASE.2024-11-07T00-52-20Z"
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

variable "argocd_notifications_enabled" {
  description = "Enable Argo CD notifications controller"
  type        = bool
  default     = false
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

# =============================================================================
# MinIO Snapshot Service Account
# =============================================================================

variable "minio_snapshot_access_key" {
  description = "Access key for cluster snapshot service account"
  type        = string
  sensitive   = true
  default     = "snapshot-admin"
}

variable "minio_snapshot_secret_key" {
  description = "Secret key for cluster snapshot service account"
  type        = string
  sensitive   = true
}

# =============================================================================
# Synology CSI - nl-nas01 (DS1621+)
# =============================================================================

variable "nl-nas01_csi_host" {
  description = "Synology NAS IP address for CSI driver"
  type        = string
  default     = "10.0.X.X"
}

variable "nl-nas01_csi_username" {
  description = "Synology DSM username for CSI"
  type        = string
  sensitive   = true
}

variable "nl-nas01_csi_password" {
  description = "Synology DSM password for CSI"
  type        = string
  sensitive   = true
}

variable "nl-nas01_csi_volume_path" {
  description = "Synology volume path for LUNs"
  type        = string
  default     = "/volume1"
}

variable "nl-nas01_csi_chart_version" {
  description = "Synology CSI Helm chart version"
  type        = string
  default     = "0.10.1"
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
  description = "Local BGP AS number for Kubernetes nodes"
  type        = number
  default     = 65001
}

variable "cilium_peer_asn" {
  description = "BGP peer AS number (ASA firewall)"
  type        = number
  default     = 65000
}

variable "cilium_peer_address" {
  description = "BGP peer IP address (ASA firewall on K8s VLAN)"
  type        = string
  default     = "10.0.X.X"
}

# =============================================================================
# External Secrets / OpenBao
# =============================================================================

variable "openbao_address" {
  description = "OpenBao server address"
  type        = string
  default     = "https://openbao.example.net:8200"
}

# =============================================================================
# Logging (Loki + Promtail)
# =============================================================================
variable "loki_storage_size" {
  description = "Loki WAL/cache PVC size"
  type        = string
  default     = "10Gi"
}

variable "loki_retention_days" {
  description = "Log retention in days"
  type        = number
  default     = 30
}

variable "loki_minio_endpoint" {
  description = "MinIO endpoint for Loki S3 storage"
  type        = string
  default     = "seaweedfs-s3.seaweedfs.svc.cluster.local:8333"
}

variable "loki_minio_bucket" {
  description = "MinIO bucket for Loki"
  type        = string
  default     = "loki"
}

variable "promtail_syslog_port" {
  description = "Promtail syslog receiver port"
  type        = number
  default     = 1514
}

variable "openbao_ca_cert" {
  description = "OpenBao CA certificate (base64 encoded)"
  type        = string
  sensitive   = true
}

# =============================================================================
# SeaweedFS Variables
# =============================================================================
variable "seaweedfs_chart_version" {
  description = "SeaweedFS Helm chart version"
  type        = string
  default     = "4.0.401"
}

variable "seaweedfs_volume_storage_size" {
  description = "Storage size per volume server"
  type        = string
  default     = "500Gi"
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
