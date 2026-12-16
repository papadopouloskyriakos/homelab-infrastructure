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

variable "awx_projects_nfs_subpath" {
  description = "Subdirectory under nfs_path holding AWX projects. Asymmetric by history (NL \"projects\", GR \"awx-projects\") — renaming the live NFS directory would orphan project data, so each site keeps its value."
  type        = string
  default     = "projects"
}

variable "awx_hostname" {
  description = "AWX web FQDN — used for CSRF_TRUSTED_ORIGINS and (when enabled) the ingress host"
  type        = string
  default     = "awx.example.net"
}

variable "awx_ingress_enabled" {
  description = "Create an ingress-nginx Ingress for AWX (GR true; NL false — NodePort only)"
  type        = bool
  default     = false
}

variable "postgres_storage_class" {
  description = "Storage class for the PostgreSQL PVC (iSCSI). Used by the module-managed PVC in static-bind mode, or passed to the AWX CR for dynamic provisioning."
  type        = string
  default     = "synology-csi-nl-nas01-iscsi-retain"
}

variable "postgres_volume_name" {
  description = "Pre-existing PV name to statically bind the PostgreSQL PVC to. Empty (default) = dynamic provisioning via postgres_storage_class. NL passes its imported volume pvc-096c2a77-83f8-4472-9c6a-d05354db188b."
  type        = string
  default     = ""
}

variable "awx_postgres_storage_size" {
  description = "PostgreSQL storage size"
  type        = string
  default     = "50Gi"
}

variable "awx_projects_storage_size" {
  description = "Projects storage size (NFS RWX)"
  type        = string
  default     = "50Gi"
}

variable "awx_operator_installed" {
  description = "Set to true after AWX Operator CRD is installed on the cluster"
  type        = bool
  default     = true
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
