# =============================================================================
# GitLab Kubernetes Agent
# =============================================================================
# Provides secure cluster connectivity to GitLab for kubectl access
# =============================================================================

variable "gitlab_agent_k8s_token" {
  description = "GitLab Agent token for k8s-agent"
  type        = string
  sensitive   = true
}

resource "helm_release" "gitlab_agent_k8s" {
  count = var.gitlab_agent_k8s_token != "" ? 1 : 0

  name             = "k8s-agent"
  repository       = "https://charts.gitlab.io"
  chart            = "gitlab-agent"
  namespace        = "gitlab-agent-k8s-agent"
  create_namespace = true
  version          = "2.21.1"

  values = [
    yamlencode({
      replicas = 2

      podDisruptionBudget = {
        enabled      = true
        minAvailable = 1
      }

      config = {
        token      = var.gitlab_agent_k8s_token
        kasAddress = "wss://gitlab.example.net/-/kubernetes-agent/"
      }

      image = {
        tag = "v18.6.0"
      }
    })
  ]
}
