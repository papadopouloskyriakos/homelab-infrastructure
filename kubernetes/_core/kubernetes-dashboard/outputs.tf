output "dashboard_url" {
  description = "Kubernetes Dashboard URL"
  value       = "https://${var.dashboard_hostname}"
}

output "dashboard_token_command" {
  description = "Command to get admin token"
  value       = "kubectl -n kubernetes-dashboard get secret dashboard-admin-token -o jsonpath='{.data.token}' | base64 -d"
}
