# =============================================================================
# cert-manager
# =============================================================================

resource "kubernetes_namespace" "cert_manager" {
  metadata {
    name = "cert-manager"
    labels = {
      "app.kubernetes.io/managed-by" = "opentofu"
    }
  }
}

resource "helm_release" "cert_manager" {
  name       = "cert-manager"
  namespace  = kubernetes_namespace.cert_manager.metadata[0].name
  repository = "https://charts.jetstack.io"
  chart      = "cert-manager"
  version    = var.chart_version

  values = [yamlencode({
    installCRDs = false

    prometheus = {
      enabled = true
      servicemonitor = {
        enabled   = var.service_monitor_enabled
        namespace = "monitoring"
      }
    }

    resources = {
      requests = {
        cpu    = "50m"
        memory = "128Mi"
      }
      limits = {
        memory = "256Mi"
      }
    }
  })]
}

# =============================================================================
# Cloudflare API Token (via External Secrets)
# =============================================================================

resource "kubernetes_manifest" "cloudflare_external_secret" {
  depends_on = [kubernetes_namespace.cert_manager]

  manifest = {
    apiVersion = "external-secrets.io/v1beta1"
    kind       = "ExternalSecret"
    metadata = {
      name      = "cloudflare-api-token"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
    }
    spec = {
      refreshInterval = "1h"
      secretStoreRef = {
        kind = "ClusterSecretStore"
        name = "openbao"
      }
      target = {
        name = "cloudflare-api-token"
      }
      data = [
        {
          secretKey = "api-token"
          remoteRef = {
            key      = "ci/cloudflare"
            property = "api-token"
          }
        }
      ]
    }
  }
}
