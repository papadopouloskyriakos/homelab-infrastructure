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
# NFS Storage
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
# Pihole
# =============================================================================

variable "pihole_password" {
  description = "Pi-hole web admin password"
  type        = string
  sensitive   = true
  default     = "changeme123"
}

# =============================================================================
# Monitoring
# =============================================================================

variable "grafana_admin_password" {
  description = "Grafana admin password"
  type        = string
  sensitive   = true
  default     = "changeme123"
}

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
# Velero & MinIO Variables - Add these to your existing variables.tf
# =============================================================================

# -----------------------------------------------------------------------------
# Domain (if not already defined)
# -----------------------------------------------------------------------------
variable "domain" {
  description = "Base domain for ingress hostnames"
  type        = string
  default     = "example.net"
}

# -----------------------------------------------------------------------------
# MinIO Variables
# -----------------------------------------------------------------------------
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
  default     = "100Gi"
}

variable "minio_version" {
  description = "MinIO Docker image version"
  type        = string
  default     = "RELEASE.2024-11-07T00-52-20Z"
}

# -----------------------------------------------------------------------------
# Velero Variables
# -----------------------------------------------------------------------------
variable "velero_chart_version" {
  description = "Velero Helm chart version"
  type        = string
  default     = "7.2.1"
}

variable "velero_ui_version" {
  description = "Velero UI Docker image version"
  type        = string
  default     = "0.2.0"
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
