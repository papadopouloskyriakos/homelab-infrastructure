# =============================================================================
# AWX Module Outputs
# =============================================================================

output "namespace" {
  description = "AWX namespace name"
  value       = kubernetes_namespace.awx.metadata[0].name
}

output "postgres_pvc" {
  description = "PostgreSQL PVC name"
  value       = kubernetes_persistent_volume_claim.awx_postgres.metadata[0].name
}

output "projects_pv" {
  description = "Projects PV name"
  value       = kubernetes_persistent_volume.awx_projects.metadata[0].name
}

output "storage_class" {
  description = "AWX storage class name"
  value       = kubernetes_storage_class.nfs_sc.metadata[0].name
}

output "awx_url" {
  description = "AWX web interface URL"
  value       = "https://awx.${var.domain}"
}
