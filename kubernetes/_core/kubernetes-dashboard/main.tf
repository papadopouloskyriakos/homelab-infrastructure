# Kubernetes Dashboard namespace
resource "kubernetes_namespace_v1" "kubernetes_dashboard" {
  metadata {
    name = "kubernetes-dashboard"
  }
}

# Helm release for Kubernetes Dashboard
# NOTE: Upstream chart repo (https://kubernetes.github.io/dashboard/) was archived
# on 2026-01-21 and index.yaml returns 404. Chart vendored locally.
resource "helm_release" "kubernetes_dashboard" {
  name      = "kubernetes-dashboard"
  chart     = "${path.module}/charts/kubernetes-dashboard-7.14.0.tgz"
  namespace = kubernetes_namespace_v1.kubernetes_dashboard.metadata[0].name

  values = [
    yamlencode({
      app = {
        ingress = {
          enabled = false # We manage ingress separately
        }
      }
      kong = {
        proxy = {
          http = {
            enabled = true
          }
        }
      }
    })
  ]
}

# Admin service account for full cluster access
resource "kubernetes_service_account_v1" "dashboard_admin" {
  metadata {
    name      = "dashboard-admin"
    namespace = kubernetes_namespace_v1.kubernetes_dashboard.metadata[0].name
  }
}

# Cluster role binding for admin access
resource "kubernetes_cluster_role_binding_v1" "dashboard_admin" {
  metadata {
    name = "dashboard-admin"
  }

  role_ref {
    api_group = "rbac.authorization.k8s.io"
    kind      = "ClusterRole"
    name      = "cluster-admin"
  }

  subject {
    kind      = "ServiceAccount"
    name      = kubernetes_service_account_v1.dashboard_admin.metadata[0].name
    namespace = kubernetes_namespace_v1.kubernetes_dashboard.metadata[0].name
  }
}

# Long-lived token for dashboard admin
resource "kubernetes_secret_v1" "dashboard_admin_token" {
  metadata {
    name      = "dashboard-admin-token"
    namespace = kubernetes_namespace_v1.kubernetes_dashboard.metadata[0].name
    annotations = {
      "kubernetes.io/service-account.name" = kubernetes_service_account_v1.dashboard_admin.metadata[0].name
    }
  }

  type = "kubernetes.io/service-account-token"
}

# Ingress for dashboard
resource "kubernetes_ingress_v1" "kubernetes_dashboard" {
  metadata {
    name      = "kubernetes-dashboard"
    namespace = kubernetes_namespace_v1.kubernetes_dashboard.metadata[0].name
    annotations = {
      "nginx.ingress.kubernetes.io/backend-protocol" = "HTTP"
    }
  }

  spec {
    ingress_class_name = "nginx"

    rule {
      host = var.dashboard_hostname

      http {
        path {
          path      = "/"
          path_type = "Prefix"

          backend {
            service {
              name = "kubernetes-dashboard-kong-proxy"
              port {
                number = 80
              }
            }
          }
        }
      }
    }
  }

  depends_on = [helm_release.kubernetes_dashboard]
}
