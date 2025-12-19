# ========================================================================
# Tetragon Module Outputs
# ========================================================================

output "tetragon_version" {
  description = "Deployed Tetragon Helm chart version"
  value       = helm_release.tetragon.version
}

output "tetragon_namespace" {
  description = "Namespace where Tetragon is deployed"
  value       = helm_release.tetragon.namespace
}

output "tetragon_export_directory" {
  description = "Directory where Tetragon exports JSON logs"
  value       = "/var/run/cilium/tetragon"
}

output "tetragon_metrics_port" {
  description = "Port exposing Tetragon Prometheus metrics"
  value       = 2112
}

output "tetragon_operator_metrics_port" {
  description = "Port exposing Tetragon Operator Prometheus metrics"
  value       = 2113
}

output "enabled_policies" {
  description = "List of enabled TracingPolicies"
  value = compact([
    var.enable_process_exec_policy ? "process-execution-monitor" : "",
    var.enable_sensitive_files_policy ? "sensitive-file-access-monitor" : "",
    var.enable_privilege_escalation_policy ? "privilege-escalation-monitor" : "",
    var.enable_kubectl_exec_policy ? "kubectl-exec-monitor" : "",
    var.enable_network_monitor_policy ? "network-connection-monitor" : "",
  ])
}

output "grafana_dashboard_enabled" {
  description = "Whether Grafana dashboard is deployed"
  value       = var.enable_grafana_dashboard
}
