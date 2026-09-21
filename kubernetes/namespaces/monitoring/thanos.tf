# =============================================================================
# Thanos - Long-term Metrics Storage & Global Query
# =============================================================================
# Deploys Thanos components for:
# - Long-term metric storage in SeaweedFS S3
# - Cross-site metric federation via Thanos Query
# - Data compaction and downsampling
#
# Architecture:
#   Prometheus (existing) + Thanos Sidecar → SeaweedFS (thanos-{site})
#   Thanos Query → queries local + remote Store Gateways
#   Thanos Store Gateway → serves historical data from S3
#   Thanos Compactor → compacts and downsamples blocks
# =============================================================================

# -----------------------------------------------------------------------------
# ExternalSecret - Thanos S3 Credentials from OpenBao
# -----------------------------------------------------------------------------
resource "kubernetes_manifest" "thanos_s3_credentials" {
  manifest = {
    apiVersion = "external-secrets.io/v1"
    kind       = "ExternalSecret"
    metadata = {
      name      = "thanos-objstore-config"
      namespace = "monitoring"
      labels = merge(var.common_labels, {
        "app.kubernetes.io/name"      = "thanos"
        "app.kubernetes.io/component" = "objstore"
      })
    }
    spec = {
      refreshInterval = "1h"
      secretStoreRef = {
        name = "openbao"
        kind = "ClusterSecretStore"
      }
      target = {
        name           = "thanos-objstore-config"
        creationPolicy = "Owner"
        deletionPolicy = "Retain"
        template = {
          engineVersion = "v2"
          data = {
            "objstore.yml" = <<-EOT
type: S3
config:
  bucket: ${var.thanos_bucket_name}
  endpoint: ${var.thanos_s3_endpoint}
  access_key: "{{ .access_key }}"
  secret_key: "{{ .secret_key }}"
  insecure: true
  signature_version2: false
  http_config:
    idle_conn_timeout: 1m30s
    response_header_timeout: 2m
    insecure_skip_verify: true
EOT
          }
        }
      }
      data = [
        {
          secretKey = "access_key"
          remoteRef = {
            key      = var.thanos_openbao_secret_path
            property = "access_key"
          }
        },
        {
          secretKey = "secret_key"
          remoteRef = {
            key      = var.thanos_openbao_secret_path
            property = "secret_key"
          }
        }
      ]
    }
  }

  depends_on = [helm_release.monitoring]
}

# -----------------------------------------------------------------------------
# Thanos Query - Global Query Layer (HA)
# -----------------------------------------------------------------------------
# Queries both local Prometheus/Sidecar and Store Gateways for unified view
resource "kubernetes_deployment_v1" "thanos_query" {
  metadata {
    name      = "thanos-query"
    namespace = "monitoring"
    labels = merge(var.common_labels, {
      "app.kubernetes.io/name"      = "thanos"
      "app.kubernetes.io/component" = "query"
    })
  }

  spec {
    replicas = var.thanos_query_replicas

    selector {
      match_labels = {
        "app.kubernetes.io/name"      = "thanos"
        "app.kubernetes.io/component" = "query"
      }
    }

    template {
      metadata {
        labels = merge(var.common_labels, {
          "app.kubernetes.io/name"      = "thanos"
          "app.kubernetes.io/component" = "query"
        })
      }

      spec {
        service_account_name = "thanos-query"

        affinity {
          node_affinity {
            required_during_scheduling_ignored_during_execution {
              node_selector_term {
                match_expressions {
                  key      = "node-role.kubernetes.io/control-plane"
                  operator = "DoesNotExist"
                }
              }
            }
          }
          pod_anti_affinity {
            preferred_during_scheduling_ignored_during_execution {
              weight = 100
              pod_affinity_term {
                label_selector {
                  match_expressions {
                    key      = "app.kubernetes.io/component"
                    operator = "In"
                    values   = ["query"]
                  }
                }
                topology_key = "kubernetes.io/hostname"
              }
            }
          }
        }

        container {
          name  = "thanos-query"
          image = "quay.io/thanos/thanos:${var.thanos_version}"

          # Remote-site endpoints are gated on var.thanos_remote_enabled
          # (value-level concat — no resource churn). true renders the
          # historical arg list byte-identically; false queries local only.
          args = concat([
            "query",
            "--log.level=info",
            "--log.format=logfmt",
            "--http-address=0.0.0.0:9090",
            "--grpc-address=0.0.0.0:10901",
            "--query.replica-label=prometheus_replica",
            "--query.replica-label=rule_replica",
            # Local Prometheus sidecars (discovered via headless service)
            "--endpoint=dnssrv+_grpc._tcp.monitoring-thanos-sidecar.monitoring.svc.cluster.local",
            # Local Store Gateway
            "--endpoint=dnssrv+_grpc._tcp.thanos-store.monitoring.svc.cluster.local",
            ], var.thanos_remote_enabled ? [
            # Remote site Store Gateway (via Cluster Mesh)
            "--endpoint=${var.thanos_remote_store_endpoint}",
            # Remote site Sidecar (via Cluster Mesh) - real-time metrics from remote Prometheus
            "--endpoint=${var.thanos_remote_sidecar_endpoint}",
            ] : [], [
            "--query.auto-downsampling",
          ])

          port {
            name           = "http"
            container_port = 9090
            protocol       = "TCP"
          }

          port {
            name           = "grpc"
            container_port = 10901
            protocol       = "TCP"
          }

          resources {
            requests = {
              cpu    = var.thanos_query_cpu_request
              memory = var.thanos_query_memory_request
            }
            limits = {
              cpu    = var.thanos_query_cpu_limit
              memory = var.thanos_query_memory_limit
            }
          }

          liveness_probe {
            http_get {
              path = "/-/healthy"
              port = 9090
            }
            initial_delay_seconds = 30
            period_seconds        = 30
            timeout_seconds       = 10
            failure_threshold     = 4
          }

          readiness_probe {
            http_get {
              path = "/-/ready"
              port = 9090
            }
            initial_delay_seconds = 10
            period_seconds        = 10
            timeout_seconds       = 10
            failure_threshold     = 20
          }

          security_context {
            allow_privilege_escalation = false
            read_only_root_filesystem  = true
            run_as_non_root            = true
            run_as_user                = 65534
          }
        }
      }
    }
  }

  depends_on = [helm_release.monitoring]
}

# -----------------------------------------------------------------------------
# Thanos Query Service
# -----------------------------------------------------------------------------
resource "kubernetes_service_v1" "thanos_query" {
  metadata {
    name      = "thanos-query"
    namespace = "monitoring"
    labels = merge(var.common_labels, {
      "app.kubernetes.io/name"      = "thanos"
      "app.kubernetes.io/component" = "query"
    })
  }

  spec {
    type = "ClusterIP"

    selector = {
      "app.kubernetes.io/name"      = "thanos"
      "app.kubernetes.io/component" = "query"
    }

    port {
      name        = "http"
      port        = 9090
      target_port = 9090
      protocol    = "TCP"
    }

    port {
      name        = "grpc"
      port        = 10901
      target_port = 10901
      protocol    = "TCP"
    }
  }
}

# -----------------------------------------------------------------------------
# Thanos Query ServiceAccount
# -----------------------------------------------------------------------------
resource "kubernetes_service_account_v1" "thanos_query" {
  metadata {
    name      = "thanos-query"
    namespace = "monitoring"
    labels = merge(var.common_labels, {
      "app.kubernetes.io/name"      = "thanos"
      "app.kubernetes.io/component" = "query"
    })
  }
}

# -----------------------------------------------------------------------------
# Thanos Store Gateway - Serves Historical Data from S3 (HA)
# -----------------------------------------------------------------------------
resource "kubernetes_stateful_set_v1" "thanos_store" {
  metadata {
    name      = "thanos-store"
    namespace = "monitoring"
    labels = merge(var.common_labels, {
      "app.kubernetes.io/name"      = "thanos"
      "app.kubernetes.io/component" = "store"
    })
  }

  spec {
    replicas     = var.thanos_store_replicas
    service_name = "thanos-store"

    selector {
      match_labels = {
        "app.kubernetes.io/name"      = "thanos"
        "app.kubernetes.io/component" = "store"
      }
    }

    template {
      metadata {
        labels = merge(var.common_labels, {
          "app.kubernetes.io/name"      = "thanos"
          "app.kubernetes.io/component" = "store"
        })
      }

      spec {
        service_account_name = "thanos-store"
        security_context {
          fs_group = 65534
        }

        affinity {
          node_affinity {
            required_during_scheduling_ignored_during_execution {
              node_selector_term {
                match_expressions {
                  key      = "node-role.kubernetes.io/control-plane"
                  operator = "DoesNotExist"
                }
              }
            }
          }
          pod_anti_affinity {
            required_during_scheduling_ignored_during_execution {
              label_selector {
                match_expressions {
                  key      = "app.kubernetes.io/component"
                  operator = "In"
                  values   = ["store"]
                }
              }
              topology_key = "kubernetes.io/hostname"
            }
          }
        }

        container {
          name  = "thanos-store"
          image = "quay.io/thanos/thanos:${var.thanos_version}"

          args = [
            "store",
            "--log.level=info",
            "--log.format=logfmt",
            "--http-address=0.0.0.0:10902",
            "--grpc-address=0.0.0.0:10901",
            "--data-dir=/var/thanos/store",
            "--objstore.config-file=/etc/thanos/objstore.yml",
          ]

          port {
            name           = "http"
            container_port = 10902
            protocol       = "TCP"
          }

          port {
            name           = "grpc"
            container_port = 10901
            protocol       = "TCP"
          }

          volume_mount {
            name       = "objstore-config"
            mount_path = "/etc/thanos"
            read_only  = true
          }

          volume_mount {
            name       = "data"
            mount_path = "/var/thanos/store"
          }

          resources {
            requests = {
              cpu    = var.thanos_store_cpu_request
              memory = var.thanos_store_memory_request
            }
            limits = {
              cpu    = var.thanos_store_cpu_limit
              memory = var.thanos_store_memory_limit
            }
          }

          # Store startup re-reads index headers from S3; on a loaded storage
          # backend that takes minutes, and a liveness kill restarts the sync
          # from a colder state (probe-kill loop observed on GR 2026-08-16
          # during the canonical roll — gr-pve02 LIO saturation). The
          # startup probe gives it a 15-minute budget before liveness arms.
          startup_probe {
            http_get {
              path = "/-/healthy"
              port = 10902
            }
            period_seconds    = 15
            timeout_seconds   = 10
            failure_threshold = 60
          }

          liveness_probe {
            http_get {
              path = "/-/healthy"
              port = 10902
            }
            initial_delay_seconds = 30
            period_seconds        = 30
            timeout_seconds       = 10
            failure_threshold     = 8
          }

          readiness_probe {
            http_get {
              path = "/-/ready"
              port = 10902
            }
            initial_delay_seconds = 30
            period_seconds        = 10
            timeout_seconds       = 10
            failure_threshold     = 20
          }

          security_context {
            allow_privilege_escalation = false
            read_only_root_filesystem  = true
            run_as_non_root            = true
            run_as_user                = 65534
          }
        }

        volume {
          name = "objstore-config"
          secret {
            secret_name = "thanos-objstore-config"
          }
        }
      }
    }

    volume_claim_template {
      metadata {
        name = "data"
      }
      spec {
        access_modes       = ["ReadWriteOnce"]
        storage_class_name = var.thanos_storage_class
        resources {
          requests = {
            storage = var.thanos_store_storage_size
          }
        }
      }
    }
  }

  depends_on = [kubernetes_manifest.thanos_s3_credentials]
}

# -----------------------------------------------------------------------------
# Thanos Store Headless Service (for DNS discovery)
# -----------------------------------------------------------------------------
resource "kubernetes_service_v1" "thanos_store" {
  metadata {
    name      = "thanos-store"
    namespace = "monitoring"
    labels = merge(var.common_labels, {
      "app.kubernetes.io/name"      = "thanos"
      "app.kubernetes.io/component" = "store"
    })
  }

  spec {
    type       = "ClusterIP"
    cluster_ip = "None" # Headless

    selector = {
      "app.kubernetes.io/name"      = "thanos"
      "app.kubernetes.io/component" = "store"
    }

    port {
      name        = "grpc"
      port        = 10901
      target_port = 10901
      protocol    = "TCP"
    }

    port {
      name        = "http"
      port        = 10902
      target_port = 10902
      protocol    = "TCP"
    }
  }
}

# -----------------------------------------------------------------------------
# Thanos Store ServiceAccount
# -----------------------------------------------------------------------------
resource "kubernetes_service_account_v1" "thanos_store" {
  metadata {
    name      = "thanos-store"
    namespace = "monitoring"
    labels = merge(var.common_labels, {
      "app.kubernetes.io/name"      = "thanos"
      "app.kubernetes.io/component" = "store"
    })
  }
}

# -----------------------------------------------------------------------------
# Thanos Compactor - Compacts and Downsamples Blocks (Single Replica)
# -----------------------------------------------------------------------------
resource "kubernetes_stateful_set_v1" "thanos_compactor" {
  metadata {
    name      = "thanos-compactor"
    namespace = "monitoring"
    labels = merge(var.common_labels, {
      "app.kubernetes.io/name"      = "thanos"
      "app.kubernetes.io/component" = "compactor"
    })
  }

  spec {
    replicas     = var.thanos_compactor_replicas # 0 (parked) or 1 - the compactor cannot run HA
    service_name = "thanos-compactor"

    selector {
      match_labels = {
        "app.kubernetes.io/name"      = "thanos"
        "app.kubernetes.io/component" = "compactor"
      }
    }

    template {
      metadata {
        labels = merge(var.common_labels, {
          "app.kubernetes.io/name"      = "thanos"
          "app.kubernetes.io/component" = "compactor"
        })
        annotations = {
          # Velero fs-backup opt-out (2026-08-20, IFRNLLEI01PRD-2424): the
          # compactor data volume is ephemeral scratch — real state lives in
          # object storage, so backing it up has zero restore value. On GR the
          # kopia walker also raced the compactor churn into readdirent
          # EBADMSG, cancelling the PVB and marking EVERY daily PartiallyFailed
          # (5/5 since 08-17), which kept VeleroNoRecentSuccessfulBackup firing.
          "backup.velero.io/backup-volumes-excludes" = "data"
        }
      }

      spec {
        service_account_name = "thanos-compactor"
        security_context {
          fs_group = 65534
        }

        affinity {
          node_affinity {
            required_during_scheduling_ignored_during_execution {
              node_selector_term {
                match_expressions {
                  key      = "node-role.kubernetes.io/control-plane"
                  operator = "DoesNotExist"
                }
              }
            }
          }
        }

        container {
          name  = "thanos-compactor"
          image = "quay.io/thanos/thanos:${var.thanos_version}"

          args = [
            "compact",
            "--log.level=info",
            "--log.format=logfmt",
            "--http-address=0.0.0.0:10902",
            "--data-dir=/var/thanos/compact",
            "--objstore.config-file=/etc/thanos/objstore.yml",
            "--retention.resolution-raw=${var.thanos_retention_raw}",
            "--retention.resolution-5m=${var.thanos_retention_5m}",
            "--retention.resolution-1h=${var.thanos_retention_1h}",
            "--compact.concurrency=1",
            "--downsample.concurrency=1",
            "--delete-delay=${var.thanos_delete_delay}",
            # Mark a block with out-of-order chunks no-compact and carry on, instead of halting
            # the whole compactor (and with it all retention) on one bad block. Hidden flag,
            # verified accepted by v0.42.4 on 2026-09-21 (IFRNLLEI01PRD-2850).
            "--compact.skip-block-with-out-of-order-chunks",
            "--wait",
          ]

          port {
            name           = "http"
            container_port = 10902
            protocol       = "TCP"
          }

          volume_mount {
            name       = "objstore-config"
            mount_path = "/etc/thanos"
            read_only  = true
          }

          volume_mount {
            name       = "data"
            mount_path = "/var/thanos/compact"
          }

          resources {
            requests = {
              cpu    = var.thanos_compactor_cpu_request
              memory = var.thanos_compactor_memory_request
            }
            limits = {
              cpu    = var.thanos_compactor_cpu_limit
              memory = var.thanos_compactor_memory_limit
            }
          }

          liveness_probe {
            http_get {
              path = "/-/healthy"
              port = 10902
            }
            initial_delay_seconds = 30
            period_seconds        = 30
            timeout_seconds       = 10
            failure_threshold     = 4
          }

          readiness_probe {
            http_get {
              path = "/-/ready"
              port = 10902
            }
            initial_delay_seconds = 30
            period_seconds        = 10
            timeout_seconds       = 10
            failure_threshold     = 20
          }

          security_context {
            allow_privilege_escalation = false
            read_only_root_filesystem  = true
            run_as_non_root            = true
            run_as_user                = 65534
          }
        }

        volume {
          name = "objstore-config"
          secret {
            secret_name = "thanos-objstore-config"
          }
        }
      }
    }

    volume_claim_template {
      metadata {
        name = "data"
      }
      spec {
        access_modes       = ["ReadWriteOnce"]
        storage_class_name = var.thanos_storage_class
        resources {
          requests = {
            storage = var.thanos_compactor_storage_size
          }
        }
      }
    }
  }

  depends_on = [kubernetes_manifest.thanos_s3_credentials]
}

# -----------------------------------------------------------------------------
# Thanos Compactor Service
# -----------------------------------------------------------------------------
resource "kubernetes_service_v1" "thanos_compactor" {
  metadata {
    name      = "thanos-compactor"
    namespace = "monitoring"
    labels = merge(var.common_labels, {
      "app.kubernetes.io/name"      = "thanos"
      "app.kubernetes.io/component" = "compactor"
    })
  }

  spec {
    type = "ClusterIP"

    selector = {
      "app.kubernetes.io/name"      = "thanos"
      "app.kubernetes.io/component" = "compactor"
    }

    port {
      name        = "http"
      port        = 10902
      target_port = 10902
      protocol    = "TCP"
    }
  }
}

# -----------------------------------------------------------------------------
# Thanos Compactor ServiceAccount
# -----------------------------------------------------------------------------
resource "kubernetes_service_account_v1" "thanos_compactor" {
  metadata {
    name      = "thanos-compactor"
    namespace = "monitoring"
    labels = merge(var.common_labels, {
      "app.kubernetes.io/name"      = "thanos"
      "app.kubernetes.io/component" = "compactor"
    })
  }
}

# -----------------------------------------------------------------------------
# Thanos Sidecar Service (for Query discovery)
# -----------------------------------------------------------------------------
# This headless service allows Thanos Query to discover Prometheus sidecars
resource "kubernetes_service_v1" "thanos_sidecar" {
  metadata {
    name      = "monitoring-thanos-sidecar"
    namespace = "monitoring"
    labels = merge(var.common_labels, {
      "app.kubernetes.io/name"      = "thanos"
      "app.kubernetes.io/component" = "sidecar"
    })
  }

  spec {
    type       = "ClusterIP"
    cluster_ip = "None" # Headless

    selector = {
      "app.kubernetes.io/name"      = "prometheus"
      "operator.prometheus.io/name" = "monitoring-kube-prometheus-prometheus"
    }

    port {
      name        = "grpc"
      port        = 10901
      target_port = 10901
      protocol    = "TCP"
    }

    port {
      name        = "http"
      port        = 10902
      target_port = 10902
      protocol    = "TCP"
    }
  }

  depends_on = [helm_release.monitoring]
}

# -----------------------------------------------------------------------------
# ServiceMonitor - Thanos Components Metrics
# -----------------------------------------------------------------------------
resource "kubernetes_manifest" "thanos_servicemonitor" {
  manifest = {
    apiVersion = "monitoring.coreos.com/v1"
    kind       = "ServiceMonitor"
    metadata = {
      name      = "thanos"
      namespace = "monitoring"
      labels = merge(var.common_labels, {
        "app.kubernetes.io/name" = "thanos"
        release                  = "monitoring"
      })
    }
    spec = {
      selector = {
        matchLabels = {
          "app.kubernetes.io/name" = "thanos"
        }
      }
      namespaceSelector = {
        matchNames = ["monitoring"]
      }
      endpoints = [
        {
          port     = "http"
          path     = "/metrics"
          interval = "30s"
        }
      ]
    }
  }

  depends_on = [helm_release.monitoring]
}

# -----------------------------------------------------------------------------
# Ingress - Thanos Query UI
# -----------------------------------------------------------------------------
resource "kubernetes_ingress_v1" "thanos_query" {
  count = var.thanos_ingress_enabled ? 1 : 0

  metadata {
    name      = "thanos-query"
    namespace = "monitoring"
    labels = merge(var.common_labels, {
      "app.kubernetes.io/name"      = "thanos"
      "app.kubernetes.io/component" = "query"
    })
  }

  spec {
    ingress_class_name = "nginx"

    rule {
      host = var.thanos_query_hostname

      http {
        path {
          path      = "/"
          path_type = "Prefix"

          backend {
            service {
              name = kubernetes_service_v1.thanos_query.metadata[0].name
              port {
                number = 9090
              }
            }
          }
        }
      }
    }
  }
}

# -----------------------------------------------------------------------------
# Global Service for Cross-Site Query (Cilium Cluster Mesh)
# -----------------------------------------------------------------------------
resource "kubernetes_service_v1" "thanos_store_global" {
  metadata {
    name      = "thanos-store-${var.site_code}"
    namespace = "monitoring"
    labels = merge(var.common_labels, {
      "app.kubernetes.io/name"      = "thanos"
      "app.kubernetes.io/component" = "store"
      "app.kubernetes.io/instance"  = "thanos-${var.site_code}"
    })
    annotations = {
      "service.cilium.io/global" = "true"
      "service.cilium.io/shared" = "true"
    }
  }

  spec {
    selector = {
      "app.kubernetes.io/name"      = "thanos"
      "app.kubernetes.io/component" = "store"
    }

    port {
      name        = "grpc"
      port        = 10901
      target_port = 10901
      protocol    = "TCP"
    }

    type = "ClusterIP"
  }

  depends_on = [kubernetes_stateful_set_v1.thanos_store]
}

# -----------------------------------------------------------------------------
# Stub Service for Remote Site's Store Gateway (via Cluster Mesh)
# -----------------------------------------------------------------------------
resource "kubernetes_service_v1" "thanos_store_remote" {
  metadata {
    name      = "thanos-store-${var.remote_site_code}"
    namespace = "monitoring"
    labels = merge(var.common_labels, {
      "app.kubernetes.io/name"      = "thanos"
      "app.kubernetes.io/component" = "store"
      "app.kubernetes.io/instance"  = "thanos-${var.remote_site_code}"
      "cilium.io/cluster-mesh"      = "remote-stub"
    })
    annotations = {
      "service.cilium.io/global" = "true"
      "service.cilium.io/shared" = "true"
      "description"              = "Stub service for ${var.remote_site_code} Thanos Store - endpoints via Cluster Mesh"
    }
  }

  spec {
    # NO selector - endpoints come from remote cluster via Cluster Mesh

    port {
      name        = "grpc"
      port        = 10901
      target_port = "10901"
      protocol    = "TCP"
    }

    type = "ClusterIP"
  }
}

# -----------------------------------------------------------------------------
# Global Service for Cross-Site Sidecar Query (Cilium Cluster Mesh)
# -----------------------------------------------------------------------------
# Exposes local Thanos Sidecar as a global service so the remote site's
# Thanos Query can discover and query real-time metrics from this site's Prometheus
resource "kubernetes_service_v1" "thanos_sidecar_global" {
  metadata {
    name      = "thanos-sidecar-${var.site_code}"
    namespace = "monitoring"
    labels = merge(var.common_labels, {
      "app.kubernetes.io/name"      = "thanos"
      "app.kubernetes.io/component" = "sidecar"
      "app.kubernetes.io/instance"  = "thanos-${var.site_code}"
    })
    annotations = {
      "service.cilium.io/global" = "true"
      "service.cilium.io/shared" = "true"
    }
  }

  spec {
    selector = {
      "app.kubernetes.io/name"      = "prometheus"
      "operator.prometheus.io/name" = "monitoring-kube-prometheus-prometheus"
    }

    port {
      name        = "grpc"
      port        = 10901
      target_port = 10901
      protocol    = "TCP"
    }

    type = "ClusterIP"
  }

  depends_on = [helm_release.monitoring]
}

# -----------------------------------------------------------------------------
# Stub Service for Remote Site's Sidecar (via Cluster Mesh)
# -----------------------------------------------------------------------------
# Allows Thanos Query to discover the remote site's Prometheus sidecar
# for real-time cross-site queries (not just historical via Store Gateway)
resource "kubernetes_service_v1" "thanos_sidecar_remote" {
  metadata {
    name      = "thanos-sidecar-${var.remote_site_code}"
    namespace = "monitoring"
    labels = merge(var.common_labels, {
      "app.kubernetes.io/name"      = "thanos"
      "app.kubernetes.io/component" = "sidecar"
      "app.kubernetes.io/instance"  = "thanos-${var.remote_site_code}"
      "cilium.io/cluster-mesh"      = "remote-stub"
    })
    annotations = {
      "service.cilium.io/global" = "true"
      "service.cilium.io/shared" = "true"
      "description"              = "Stub service for ${var.remote_site_code} Thanos Sidecar - endpoints via Cluster Mesh"
    }
  }

  spec {
    # NO selector - endpoints come from remote cluster via Cluster Mesh

    port {
      name        = "grpc"
      port        = 10901
      target_port = "10901"
      protocol    = "TCP"
    }

    type = "ClusterIP"
  }
}
