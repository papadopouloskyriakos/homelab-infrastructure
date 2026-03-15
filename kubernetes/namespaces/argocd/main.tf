# =============================================================================
# Argo CD - GitOps Continuous Delivery
# =============================================================================
# Provides declarative GitOps for Kubernetes applications
# UI accessible via NodePort or Ingress
# =============================================================================

# -----------------------------------------------------------------------------
# Namespace
# -----------------------------------------------------------------------------
resource "kubernetes_namespace" "argocd" {
  metadata {
    name = "argocd"

    labels = merge(var.common_labels, {
      "app.kubernetes.io/name"    = "argocd"
      "app.kubernetes.io/part-of" = "argocd"
    })
  }
}

# -----------------------------------------------------------------------------
# ExternalSecret for GitLab Repository Credentials
# -----------------------------------------------------------------------------
# Creates the repository secret BEFORE Helm release
# ArgoCD auto-discovers secrets with the repository label
# -----------------------------------------------------------------------------
resource "kubernetes_manifest" "gitlab_repo_creds" {
  manifest = {
    apiVersion = "external-secrets.io/v1"
    kind       = "ExternalSecret"
    metadata = {
      name      = "gitlab-repo-creds"
      namespace = kubernetes_namespace.argocd.metadata[0].name
      labels = {
        environment  = "production"
        "managed-by" = "opentofu"
      }
    }
    spec = {
      refreshInterval = "1h"
      secretStoreRef = {
        name = "openbao"
        kind = "ClusterSecretStore"
      }
      target = {
        name           = "gitlab-repo-creds"
        creationPolicy = "Owner"
        deletionPolicy = "Retain"
        template = {
          metadata = {
            labels = {
              # This label is required for ArgoCD to recognize it as a repository secret
              "argocd.argoproj.io/secret-type" = "repository"
            }
          }
        }
      }
      data = [
        {
          secretKey = "username"
          remoteRef = {
            key      = "k8s/argocd/gitlab-repo-creds"
            property = "username"
          }
        },
        {
          secretKey = "password"
          remoteRef = {
            key      = "k8s/argocd/gitlab-repo-creds"
            property = "password"
          }
        },
        {
          secretKey = "url"
          remoteRef = {
            key      = "k8s/argocd/gitlab-repo-creds"
            property = "url"
          }
        },
        {
          secretKey = "type"
          remoteRef = {
            key      = "k8s/argocd/gitlab-repo-creds"
            property = "type"
          }
        }
      ]
    }
  }

  depends_on = [kubernetes_namespace.argocd]
}

# -----------------------------------------------------------------------------
# Argo CD Helm Release
# -----------------------------------------------------------------------------
resource "helm_release" "argocd" {
  name       = "argocd"
  repository = "https://argoproj.github.io/argo-helm"
  chart      = "argo-cd"
  namespace  = kubernetes_namespace.argocd.metadata[0].name
  version    = var.argocd_chart_version
  timeout    = 600
  wait       = true

  # Ensure ExternalSecret creates the repo credentials first
  depends_on = [
    kubernetes_namespace.argocd,
    kubernetes_manifest.gitlab_repo_creds
  ]

  values = [
    yamlencode({
      global = {
        domain = "argocd.${var.domain}"
        # Force Helm upgrade to deploy notifications controller (2026-03-14)
        revisionHistoryLimit = 3
      }

      server = {
        replicas = 2

        pdb = {
          enabled      = true
          minAvailable = 1
        }

        service = {
          type          = "NodePort"
          nodePortHttps = var.argocd_nodeport
        }

        ingress = {
          enabled          = var.argocd_ingress_enabled
          ingressClassName = "nginx"
          hostname         = "argocd.${var.domain}"
          annotations = {
            "nginx.ingress.kubernetes.io/ssl-passthrough"  = "true"
            "nginx.ingress.kubernetes.io/backend-protocol" = "HTTPS"
          }
          tls = var.argocd_ingress_enabled
        }

        extraArgs = var.argocd_insecure_mode ? ["--insecure"] : []

        resources = {
          requests = {
            cpu    = "100m"
            memory = "256Mi"
          }
          limits = {
            cpu    = "500m"
            memory = "512Mi"
          }
        }
      }

      controller = {
        replicas = 1

        pdb = {
          enabled      = true
          minAvailable = 1
        }

        resources = {
          requests = {
            cpu    = "250m"
            memory = "512Mi"
          }
          limits = {
            cpu    = "1"
            memory = "1Gi"
          }
        }
      }

      repoServer = {
        replicas = 2

        pdb = {
          enabled      = true
          minAvailable = 1
        }

        resources = {
          requests = {
            cpu    = "100m"
            memory = "256Mi"
          }
          limits = {
            cpu    = "500m"
            memory = "512Mi"
          }
        }
      }

      redis = {
        pdb = {
          enabled      = true
          minAvailable = 1
        }

        resources = {
          requests = {
            cpu    = "50m"
            memory = "64Mi"
          }
          limits = {
            cpu    = "200m"
            memory = "128Mi"
          }
        }
      }

      applicationSet = {
        enabled  = true
        replicas = 1

        pdb = {
          enabled      = true
          minAvailable = 1
        }

        resources = {
          requests = {
            cpu    = "50m"
            memory = "64Mi"
          }
          limits = {
            cpu    = "200m"
            memory = "256Mi"
          }
        }
      }

      notifications = {
        enabled = var.argocd_notifications_enabled

        notifiers = {
          "service.webhook.matrix-alerts" = <<-EOT
            url: https://matrix.example.net/_matrix/client/v3/rooms/!xeNxtpScJWCmaFjeCL:matrix.example.net/send/m.room.message/argocd-$${time.Now.Unix}
            headers:
            - name: Authorization
              value: Bearer ${var.argocd_matrix_token}
            - name: Content-Type
              value: application/json
          EOT
        }

        subscriptions = [
          {
            recipients = ["webhook:matrix-alerts"]
            triggers   = ["on-health-degraded", "on-sync-failed", "on-sync-status-unknown"]
          }
        ]

        templates = {
          "template.app-health-degraded"     = <<-EOT
            webhook:
              matrix-alerts:
                method: PUT
                body: |
                  {"msgtype":"m.text","body":"[ArgoCD] {{.app.metadata.name}} health DEGRADED\nStatus: {{.app.status.health.status}}\nSync: {{.app.status.sync.status}}\nURL: https://argocd.example.net/applications/{{.app.metadata.name}}"}
          EOT
          "template.app-sync-failed"         = <<-EOT
            webhook:
              matrix-alerts:
                method: PUT
                body: |
                  {"msgtype":"m.text","body":"[ArgoCD] {{.app.metadata.name}} sync FAILED\nError: {{.app.status.operationState.message}}\nURL: https://argocd.example.net/applications/{{.app.metadata.name}}"}
          EOT
          "template.app-sync-status-unknown" = <<-EOT
            webhook:
              matrix-alerts:
                method: PUT
                body: |
                  {"msgtype":"m.text","body":"[ArgoCD] {{.app.metadata.name}} sync status UNKNOWN\nURL: https://argocd.example.net/applications/{{.app.metadata.name}}"}
          EOT
          "template.app-sync-succeeded"      = <<-EOT
            webhook:
              matrix-alerts:
                method: PUT
                body: |
                  {"msgtype":"m.text","body":"[ArgoCD] {{.app.metadata.name}} synced successfully\nRevision: {{.app.status.sync.revision}}\nURL: https://argocd.example.net/applications/{{.app.metadata.name}}"}
          EOT
        }

        triggers = {
          "trigger.on-health-degraded"     = <<-EOT
            - description: Application health degraded
              send:
              - app-health-degraded
              when: app.status.health.status == 'Degraded'
          EOT
          "trigger.on-sync-failed"         = <<-EOT
            - description: Application sync failed
              send:
              - app-sync-failed
              when: app.status.operationState != nil and app.status.operationState.phase in ['Error', 'Failed']
          EOT
          "trigger.on-sync-status-unknown" = <<-EOT
            - description: Application sync status unknown
              send:
              - app-sync-status-unknown
              when: app.status.sync.status == 'Unknown'
          EOT
          "trigger.on-sync-succeeded"      = <<-EOT
            - description: Application synced successfully
              oncePer: app.status.sync.revision
              send:
              - app-sync-succeeded
              when: app.status.operationState != nil and app.status.operationState.phase in ['Succeeded'] and app.status.health.status == 'Healthy'
          EOT
        }
      }

      dex = {
        enabled = var.argocd_dex_enabled
      }

      redis-ha = {
        enabled = false
      }

      configs = {
        repositories = var.argocd_repositories

        ssh = {
          knownHosts = var.argocd_ssh_known_hosts
        }

        rbac = {
          "policy.default" = "role:readonly"
          "policy.csv"     = <<-EOT
            g, admins, role:admin
          EOT
        }

        params = {
          "server.insecure" = var.argocd_insecure_mode
        }

        cm = {
          "resource.exclusions" = yamlencode([
            {
              apiGroups = ["velero.io"]
              kinds     = ["Backup", "Restore", "DeleteBackupRequest", "PodVolumeBackup", "PodVolumeRestore", "BackupRepository"]
              clusters  = ["*"]
            }
          ])
        }
      }
    })
  ]
}

# -----------------------------------------------------------------------------
# ExternalSecret for ArgoCD Redis Password
# -----------------------------------------------------------------------------
# Redis password stored in OpenBao for persistence across reboots
# -----------------------------------------------------------------------------
resource "kubernetes_manifest" "argocd_redis_secret" {
  manifest = {
    apiVersion = "external-secrets.io/v1"
    kind       = "ExternalSecret"
    metadata = {
      name      = "argocd-redis"
      namespace = kubernetes_namespace.argocd.metadata[0].name
      labels = {
        environment  = "production"
        "managed-by" = "opentofu"
      }
    }
    spec = {
      refreshInterval = "1h"
      secretStoreRef = {
        name = "openbao"
        kind = "ClusterSecretStore"
      }
      target = {
        name           = "argocd-redis"
        creationPolicy = "Owner"
        deletionPolicy = "Retain"
      }
      data = [
        {
          secretKey = "auth"
          remoteRef = {
            key      = "secret/k8s/argocd/redis"
            property = "auth"
          }
        }
      ]
    }
  }

  depends_on = [kubernetes_namespace.argocd]
}
