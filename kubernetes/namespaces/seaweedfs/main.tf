# =============================================================================
# SeaweedFS Module
# =============================================================================
# Distributed storage for S3-compatible object storage
# Replaces MinIO for HA cross-site replication
# =============================================================================

terraform {
  required_providers {
    kubernetes = {
      source = "hashicorp/kubernetes"
    }
    helm = {
      source = "hashicorp/helm"
    }
  }
}

# =============================================================================
# Namespace
# =============================================================================
resource "kubernetes_namespace" "seaweedfs" {
  metadata {
    name = "seaweedfs"
    labels = {
      "app.kubernetes.io/name"       = "seaweedfs"
      "app.kubernetes.io/managed-by" = "opentofu"
      "environment"                  = "production"
      "pod-security.kubernetes.io/enforce" = "privileged"
    }
  }
}

# =============================================================================
# ExternalSecret - S3 Credentials from OpenBao
# =============================================================================
# IMPORTANT: The secret key MUST be named "seaweedfs_s3_config" and contain
# inline JSON with the S3 identity configuration.
# 
# OpenBao path: secret/k8s/seaweedfs/s3-credentials
# OpenBao key: seaweedfs_s3_config
# Value format: {"identities":[{"name":"admin","credentials":[{"accessKey":"...","secretKey":"..."}],"actions":["Admin","Read","Write"]}]}
# =============================================================================
resource "kubernetes_manifest" "seaweedfs_externalsecret" {
  manifest = {
    apiVersion = "external-secrets.io/v1beta1"
    kind       = "ExternalSecret"
    metadata = {
      name      = "seaweedfs-s3-config"
      namespace = kubernetes_namespace.seaweedfs.metadata[0].name
      labels = {
        "app.kubernetes.io/name"       = "seaweedfs"
        "app.kubernetes.io/component"  = "s3"
        "app.kubernetes.io/managed-by" = "opentofu"
        "environment"                  = "production"
      }
    }
    spec = {
      refreshInterval = "1h"
      secretStoreRef = {
        name = "openbao"
        kind = "ClusterSecretStore"
      }
      target = {
        name           = "seaweedfs-s3-config"
        creationPolicy = "Owner"
        deletionPolicy = "Retain"
      }
      data = [
        {
          secretKey = "seaweedfs_s3_config"
          remoteRef = {
            key      = "k8s/seaweedfs/s3-credentials"
            property = "seaweedfs_s3_config"
          }
        }
      ]
    }
  }

  depends_on = [kubernetes_namespace.seaweedfs]
}

# =============================================================================
# Helm Release - SeaweedFS
# =============================================================================
resource "helm_release" "seaweedfs" {
  name       = "seaweedfs"
  namespace  = kubernetes_namespace.seaweedfs.metadata[0].name
  repository = "https://seaweedfs.github.io/seaweedfs/helm"
  chart      = "seaweedfs"
  version    = var.seaweedfs_chart_version

  timeout = 600
  wait    = true

  values = [
    templatefile("${path.module}/values.yaml.tpl", {
      storage_class       = var.storage_class
      master_storage_size = var.master_storage_size
      volume_storage_size = var.volume_storage_size
      filer_storage_size  = var.filer_storage_size
      node_region         = var.node_region
    })
  ]

  depends_on = [
    kubernetes_namespace.seaweedfs,
    kubernetes_manifest.seaweedfs_externalsecret
  ]
}

# =============================================================================
# ServiceMonitor - Prometheus Metrics
# =============================================================================
resource "kubernetes_manifest" "seaweedfs_servicemonitor" {
  manifest = {
    apiVersion = "monitoring.coreos.com/v1"
    kind       = "ServiceMonitor"
    metadata = {
      name      = "seaweedfs"
      namespace = kubernetes_namespace.seaweedfs.metadata[0].name
      labels = {
        "release"     = "monitoring"
        "environment" = "production"
        "managed-by"  = "opentofu"
        "repository"  = "infrastructure-nl-production"
      }
    }
    spec = {
      selector = {
        matchLabels = {
          "app.kubernetes.io/name" = "seaweedfs"
        }
      }
      endpoints = [
        {
          port     = "metrics"
          path     = "/metrics"
          interval = "30s"
        }
      ]
    }
  }

  depends_on = [helm_release.seaweedfs]
}
