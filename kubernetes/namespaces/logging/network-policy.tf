# =============================================================================
# Cilium Network Policy - Logging Namespace
# =============================================================================

resource "kubernetes_manifest" "logging_network_policy" {
  manifest = {
    apiVersion = "cilium.io/v2"
    kind       = "CiliumNetworkPolicy"
    metadata = {
      name      = "logging-policy"
      namespace = kubernetes_namespace.logging.metadata[0].name
      labels    = var.common_labels
    }
    spec = {
      # Apply to all pods in logging namespace
      endpointSelector = {}

      ingress = [
        # Allow intra-namespace communication (Promtail -> Loki)
        {
          fromEndpoints = [
            {
              matchLabels = {
                "k8s:io.kubernetes.pod.namespace" = "logging"
              }
            }
          ]
        },
        # Allow Grafana to query Loki
        {
          fromEndpoints = [
            {
              matchLabels = {
                "k8s:io.kubernetes.pod.namespace" = "monitoring"
              }
            }
          ]
          toPorts = [
            {
              ports = [
                { port = "3100", protocol = "TCP" }
              ]
            }
          ]
        },
        # Allow Prometheus to scrape metrics
        {
          fromEndpoints = [
            {
              matchLabels = {
                "app.kubernetes.io/name"          = "prometheus"
                "k8s:io.kubernetes.pod.namespace" = "monitoring"
              }
            }
          ]
          toPorts = [
            {
              ports = [
                { port = "3100", protocol = "TCP" },
                { port = "3101", protocol = "TCP" },
                { port = "3500", protocol = "TCP" } # loki-canary /metrics: scraped by the ServiceMonitor, blocked here until 2026-09-25 (TargetDown since 09-10)
              ]
            }
          ]
        },
        # Allow syslog from external sources (via LoadBalancer)
        {
          fromEntities = ["world"]
          toPorts = [
            {
              ports = [
                { port = tostring(var.promtail_syslog_port), protocol = "TCP" }
              ]
            }
          ]
        }
      ]

      egress = concat([
        # Allow DNS resolution
        {
          toEndpoints = [
            {
              matchLabels = {
                "k8s-app"                         = "kube-dns"
                "k8s:io.kubernetes.pod.namespace" = "kube-system"
              }
            }
          ]
          toPorts = [
            {
              ports = [
                { port = "53", protocol = "UDP" },
                { port = "53", protocol = "TCP" }
              ]
            }
          ]
        },
        # Allow Promtail to reach Kubernetes API (pod discovery)
        {
          toEntities = ["kube-apiserver"]
          toPorts = [
            {
              ports = [
                { port = "6443", protocol = "TCP" }
              ]
            }
          ]
        },
        # Allow Loki to reach the backup gateway (crypt -> Hetzner), the `s3`
        # store since 2026-09-23 (IFRNLLEI01PRD-2850)
        {
          toEndpoints = [
            {
              matchLabels = {
                "k8s:io.kubernetes.pod.namespace" = "backup-gateway"
                "app.kubernetes.io/name"          = "backup-gateway"
              }
            }
          ]
          toPorts = [
            {
              ports = [
                { port = "8080", protocol = "TCP" }
              ]
            }
          ]
        },
        # Allow Loki to reach SeaweedFS S3 (the `legacy` store until it ages out)
        {
          toEndpoints = [
            {
              matchLabels = {
                "k8s:io.kubernetes.pod.namespace" = "seaweedfs"
              }
            }
          ]
          toPorts = [
            {
              ports = [
                { port = "8333", protocol = "TCP" }
              ]
            }
          ]
        },
        # Allow intra-namespace communication
        {
          toEndpoints = [
            {
              matchLabels = {
                "k8s:io.kubernetes.pod.namespace" = "logging"
              }
            }
          ]
        }
        ], var.loki_ruler_enabled ? [
        # The Loki ruler delivers alerts to Alertmanager. Load-bearing: without
        # this the ruler evaluates rules and can deliver none of them.
        {
          toEndpoints = [
            {
              matchLabels = {
                "k8s:io.kubernetes.pod.namespace" = "monitoring"
                "app.kubernetes.io/name"          = "alertmanager"
              }
            }
          ]
          toPorts = [
            {
              ports = [
                { port = "9093", protocol = "TCP" }
              ]
            }
          ]
        }
      ] : [])
    }
  }

  depends_on = [kubernetes_namespace.logging]
}
