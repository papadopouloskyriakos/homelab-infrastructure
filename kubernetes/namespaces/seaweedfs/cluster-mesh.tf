# =============================================================================
# SeaweedFS Cross-Site Replication via Cilium Cluster Mesh
# =============================================================================
# This file creates:
# 1. Site-specific filer service (seaweedfs-filer-{site_code}) with Cilium global annotation
# 2. Stub service for remote site's filer (endpoints via Cluster Mesh)
# 3. filer.sync deployment for active-active cross-site replication
# =============================================================================

# -----------------------------------------------------------------------------
# Site-Specific Filer Service for Cluster Mesh (LOCAL)
# -----------------------------------------------------------------------------
# This service is marked as global, making it discoverable from the remote cluster
# via Cilium Cluster Mesh. Each site has its own named service.

resource "kubernetes_service_v1" "seaweedfs_filer_site" {
  metadata {
    name      = "seaweedfs-filer-${var.site_code}"
    namespace = kubernetes_namespace_v1.seaweedfs.metadata[0].name

    labels = merge(var.common_labels, {
      "app.kubernetes.io/name"      = "seaweedfs"
      "app.kubernetes.io/component" = "filer"
      "app.kubernetes.io/instance"  = "seaweedfs-${var.site_code}"
    })

    annotations = {
      "service.cilium.io/global" = "true"
    }
  }

  spec {
    selector = {
      "app.kubernetes.io/name"      = "seaweedfs"
      "app.kubernetes.io/component" = "filer"
    }

    port {
      name        = "filer"
      port        = 8888
      target_port = 8888
      protocol    = "TCP"
    }

    port {
      name        = "filer-grpc"
      port        = 18888
      target_port = 18888
      protocol    = "TCP"
    }

    type = "ClusterIP"
  }

  depends_on = [helm_release.seaweedfs]
}

# -----------------------------------------------------------------------------
# Stub Service for Remote Site's Filer (REMOTE via Cluster Mesh)
# -----------------------------------------------------------------------------
# This service has NO selector - endpoints are synced from the remote cluster
# via Cilium Cluster Mesh's global service mechanism.
# The remote cluster has a matching service with the same name that HAS a selector.

resource "kubernetes_service_v1" "seaweedfs_filer_remote" {
  metadata {
    name      = "seaweedfs-filer-${var.remote_site_code}"
    namespace = kubernetes_namespace_v1.seaweedfs.metadata[0].name

    labels = merge(var.common_labels, {
      "app.kubernetes.io/name"      = "seaweedfs"
      "app.kubernetes.io/component" = "filer"
      "app.kubernetes.io/instance"  = "seaweedfs-${var.remote_site_code}"
      "cilium.io/cluster-mesh"      = "remote-stub"
    })

    annotations = {
      # Global service - Cilium merges endpoints from remote cluster
      "service.cilium.io/global" = "true"
      # Description for clarity
      "description" = "Stub service for ${var.remote_site_code} filer - endpoints via Cluster Mesh"
    }
  }

  spec {
    # NO selector - this is a stub service
    # Endpoints come from the remote cluster via Cilium Cluster Mesh

    port {
      name        = "filer"
      port        = 8888
      target_port = 8888
      protocol    = "TCP"
    }

    port {
      name        = "filer-grpc"
      port        = 18888
      target_port = 18888
      protocol    = "TCP"
    }

    type = "ClusterIP"
  }

  depends_on = [kubernetes_namespace_v1.seaweedfs]
}

# -----------------------------------------------------------------------------
# filer.sync Deployment for Cross-Site Replication
# -----------------------------------------------------------------------------
# Active-active bidirectional sync between NL and GR sites
# Uses filerProxy mode since volume servers aren't directly reachable cross-site

resource "kubernetes_deployment_v1" "filer_sync" {
  count = var.enable_cross_site_replication ? 1 : 0

  metadata {
    name      = "seaweedfs-filer-sync"
    namespace = kubernetes_namespace_v1.seaweedfs.metadata[0].name

    labels = merge(var.common_labels, {
      "app.kubernetes.io/name"      = "seaweedfs"
      "app.kubernetes.io/component" = "filer-sync"
      "app.kubernetes.io/instance"  = "seaweedfs-${var.site_code}"
    })
  }

  spec {
    replicas = 1

    selector {
      match_labels = {
        "app.kubernetes.io/name"      = "seaweedfs"
        "app.kubernetes.io/component" = "filer-sync"
      }
    }

    template {
      metadata {
        labels = merge(var.common_labels, {
          "app.kubernetes.io/name"      = "seaweedfs"
          "app.kubernetes.io/component" = "filer-sync"
          "app.kubernetes.io/instance"  = "seaweedfs-${var.site_code}"
        })

        annotations = {
          "prometheus.io/scrape" = "false"
        }
      }

      spec {
        # Run on local nodes only
        node_selector = {
          "topology.kubernetes.io/region" = var.node_region
        }

        restart_policy = "Always"

        container {
          name  = "filer-sync"
          image = "chrislusf/seaweedfs:${var.seaweedfs_image_version}"

          # Active-Active bidirectional sync
          # -a: local site filer
          # -b: remote site filer (via Cluster Mesh)
          # filerProxy: route data transfers through filers (required for cross-site)
          # -{a,b}.fromTsMs: applied only when override > persisted offset (stale-checkpoint recovery floor)
          args = concat(
            [
              "filer.sync",
              "-a", "seaweedfs-filer-${var.site_code}.seaweedfs.svc.cluster.local:8888",
              "-b", "seaweedfs-filer-${var.remote_site_code}.seaweedfs.svc.cluster.local:8888",
              "-a.filerProxy",
              "-b.filerProxy",
              "-a.path", "/buckets",
              "-b.path", "/buckets",
              "-a.excludePaths", "/buckets/thanos-nl,/buckets/thanos-gr,/buckets/loki,/buckets/loki-gr,/buckets/read-canary",
              "-b.excludePaths", "/buckets/thanos-nl,/buckets/thanos-gr,/buckets/loki,/buckets/loki-gr,/buckets/read-canary",
              "-concurrency", "4",
              "-a.debug",
              "-b.debug",
            ],
            var.filer_sync_a_from_ts_ms > 0 ? ["-a.fromTsMs", tostring(var.filer_sync_a_from_ts_ms)] : [],
            var.filer_sync_b_from_ts_ms > 0 ? ["-b.fromTsMs", tostring(var.filer_sync_b_from_ts_ms)] : [],
          )

          resources {
            requests = {
              cpu    = var.filer_sync_cpu_request
              memory = var.filer_sync_memory_request
            }
            limits = {
              cpu    = var.filer_sync_cpu_limit
              memory = var.filer_sync_memory_limit
            }
          }

          # Health check - filer.sync doesn't expose health endpoint
          liveness_probe {
            exec {
              command = ["pgrep", "-f", "filer.sync"]
            }
            initial_delay_seconds = 30
            period_seconds        = 60
            timeout_seconds       = 5
            failure_threshold     = 3
          }
        }

        termination_grace_period_seconds = 30
      }
    }
  }

  depends_on = [
    helm_release.seaweedfs,
    kubernetes_service_v1.seaweedfs_filer_site,
    kubernetes_service_v1.seaweedfs_filer_remote
  ]
}
