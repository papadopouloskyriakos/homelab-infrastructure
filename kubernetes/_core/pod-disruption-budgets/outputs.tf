output "coredns_pdb" {
  value = kubernetes_pod_disruption_budget_v1.coredns.metadata[0].name
}

output "metrics_server_pdb" {
  value = kubernetes_pod_disruption_budget_v1.metrics_server.metadata[0].name
}
