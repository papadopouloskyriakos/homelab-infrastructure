# =============================================================================
# AWX Module Variables
# =============================================================================

variable "common_labels" {
  description = "Common labels to apply to all resources"
  type        = map(string)
}

variable "nfs_server" {
  description = "NFS server address"
  type        = string
}

variable "nfs_path" {
  description = "NFS base path"
  type        = string
}

variable "domain" {
  description = "Base domain for ingress URLs"
  type        = string
  default     = "example.net"
}

variable "awx_postgres_storage_size" {
  description = "PostgreSQL storage size"
  type        = string
  default     = "50Gi"
}

variable "awx_projects_storage_size" {
  description = "Projects storage size"
  type        = string
  default     = "50Gi"
}
