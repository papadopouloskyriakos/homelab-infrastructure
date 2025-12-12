# =============================================================================
# Outputs for Monitoring Module
# =============================================================================

output "namespace" {
  description = "Namespace where monitoring is deployed"
  value       = helm_release.monitoring.metadata.namespace
}

output "chart_version" {
  description = "Deployed Helm chart version"
  value       = helm_release.monitoring.metadata.version
}

output "grafana_nodeport" {
  description = "Grafana NodePort"
  value       = 30000
}

output "prometheus_nodeport" {
  description = "Prometheus NodePort"
  value       = 30090
}
# =============================================================================
# Thanos Outputs (add to existing outputs.tf)
# =============================================================================

output "thanos_query_endpoint" {
  description = "Thanos Query endpoint (internal)"
  value       = "http://thanos-query.monitoring.svc.cluster.local:9090"
}

output "thanos_query_url" {
  description = "Thanos Query URL (ingress)"
  value       = var.thanos_ingress_enabled ? "https://${var.thanos_query_hostname}" : null
}

output "thanos_store_endpoint" {
  description = "Thanos Store Gateway endpoint (internal)"
  value       = "thanos-store.monitoring.svc.cluster.local:10901"
}

output "thanos_sidecar_endpoint" {
  description = "Thanos Sidecar endpoint (internal)"
  value       = "monitoring-thanos-sidecar.monitoring.svc.cluster.local:10901"
}
