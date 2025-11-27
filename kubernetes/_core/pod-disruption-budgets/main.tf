# =============================================================================
# Pod Disruption Budgets - Core Services
# =============================================================================

# CoreDNS (2 replicas)
resource "kubernetes_pod_disruption_budget_v1" "coredns" {
  metadata {
    name      = "coredns-pdb"
    namespace = "kube-system"
    labels    = var.common_labels
  }

  spec {
    min_available = "1"
    selector {
      match_labels = {
        "k8s-app" = "kube-dns"
      }
    }
  }
}

# Metrics Server (1 replica)
resource "kubernetes_pod_disruption_budget_v1" "metrics_server" {
  metadata {
    name      = "metrics-server-pdb"
    namespace = "kube-system"
    labels    = var.common_labels
  }

  spec {
    min_available = "1"
    selector {
      match_labels = {
        "k8s-app" = "metrics-server"
      }
    }
  }
}
