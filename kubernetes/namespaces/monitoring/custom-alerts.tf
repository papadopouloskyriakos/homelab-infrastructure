# =============================================================================
# Custom Prometheus Alert Rules
# Covers gaps not included in kube-prometheus-stack defaults:
# - OOM kills, Ingress health, Cilium/CNI, NFS mounts, App health
#
# CANONICAL (NL<->GR mirror, 2026-08-16): this file is byte-identical in both
# repos and holds only cluster-scope rules. Estate-scope rules (Pacemaker,
# Omoikane ClamAV/restic/systemd) live in estate-alerts.tf — NL repo only,
# mirror-exempt. The 3 legacy counter-based Velero rules were DELETED here:
# superseded by the gauge-based rules in velero-backup-alerts.tf (both sites),
# see the report / MR description.
# =============================================================================

resource "kubernetes_manifest" "custom_alert_rules" {
  manifest = {
    apiVersion = "monitoring.coreos.com/v1"
    kind       = "PrometheusRule"
    metadata = {
      name      = "custom-alert-rules"
      namespace = "monitoring"
      labels = {
        "app.kubernetes.io/part-of" = "kube-prometheus"
        "prometheus"                = "monitoring"
        "role"                      = "alert-rules"
        "release"                   = "monitoring"
      }
    }
    spec = {
      groups = [
        {
          name = "custom-oom"
          rules = [
            {
              alert = "ContainerOOMKilled"
              # last_terminated_reason latches for the LIFETIME of the pod, so on its own
              # this fires forever after a single OOM and cannot distinguish "OOMing now"
              # from "OOMed once and has been healthy for days" - on 2026-08-27 it held 3
              # criticals open for pods last killed 29h and 4d17h earlier. Gate it on an
              # OOM that actually happened in the last 15m so it describes the present.
              # Uses the last_terminated TIMESTAMP rather than increase() on
              # restarts_total: a container that OOMs on a fresh pod already reads
              # restarts_total=1 at its first sample, so increase() never observes the
              # 0->1 transition and would silently miss exactly that case. Control ladder
              # on notrf01 2026-08-27: <30d=3 series, <5d=2, <2d=1, <15m=0.
              expr = "kube_pod_container_status_last_terminated_reason{reason=\"OOMKilled\"} == 1 and on (namespace, pod, container) (time() - kube_pod_container_status_last_terminated_timestamp) < 900"
              for  = "0m"
              labels = {
                severity = "critical"
              }
              annotations = {
                summary     = "Container {{ $labels.container }} in pod {{ $labels.pod }} ({{ $labels.namespace }}) was OOM killed"
                description = "Container {{ $labels.container }} in pod {{ $labels.pod }} namespace {{ $labels.namespace }} was OOM killed. This indicates the container needs more memory or has a memory leak."
              }
            },
            {
              alert = "ContainerMemoryNearLimit"
              expr  = "(container_memory_working_set_bytes / container_spec_memory_limit_bytes) > 0.9 and container_spec_memory_limit_bytes > 0"
              for   = "5m"
              labels = {
                severity = "warning"
              }
              annotations = {
                summary     = "Container {{ $labels.container }} in {{ $labels.pod }} ({{ $labels.namespace }}) using >90% memory limit"
                description = "Container {{ $labels.container }} is using {{ $value | humanizePercentage }} of its memory limit. OOM kill is imminent."
              }
            },
            {
              alert = "NodeOOMKill"
              expr  = "increase(node_vmstat_oom_kill[10m]) > 0"
              for   = "0m"
              labels = {
                severity = "warning"
              }
              annotations = {
                summary     = "Kernel OOM kill on node {{ $labels.instance }}"
                description = "The kernel OOM-killed a process on {{ $labels.instance }} in the last 10m ({{ $value | printf \"%.0f\" }} kills). Unlike ContainerOOMKilled this also catches non-Kubernetes processes (e.g. a colocated compose fleet on the notrf01 workers) — check whether kubelet system-reserved is sized to cover the co-resident load."
              }
            }
          ]
        },
        {
          name = "custom-ingress"
          rules = [
            {
              alert = "IngressNoBackendEndpoints"
              expr  = "kube_endpoint_address_available{namespace!=\"\"} == 0 and kube_endpoint_info{namespace!=\"\"}"
              for   = "5m"
              labels = {
                severity = "warning"
              }
              annotations = {
                summary     = "Endpoint {{ $labels.endpoint }} in {{ $labels.namespace }} has no available addresses"
                description = "The endpoint {{ $labels.endpoint }} in namespace {{ $labels.namespace }} has zero available backend addresses. Services routing to this endpoint will fail."
              }
            },
            {
              alert = "IngressHighErrorRate"
              expr  = "sum(rate(nginx_ingress_controller_requests{status=~\"5...\"}[5m])) by (ingress, namespace) / sum(rate(nginx_ingress_controller_requests[5m])) by (ingress, namespace) > 0.1"
              for   = "5m"
              labels = {
                severity = "warning"
              }
              annotations = {
                summary     = "Ingress {{ $labels.ingress }} ({{ $labels.namespace }}) has >10% error rate"
                description = "Ingress {{ $labels.ingress }} in namespace {{ $labels.namespace }} has a 5xx error rate of {{ $value | humanizePercentage }}."
              }
            },
            {
              alert = "IngressCertificateExpiringSoon"
              expr  = "(nginx_ingress_controller_ssl_expire_time_seconds - time()) / 86400 < 14"
              for   = "1h"
              labels = {
                severity = "warning"
              }
              annotations = {
                summary     = "TLS certificate for {{ $labels.host }} expires in {{ $value | humanize }} days"
                description = "The TLS certificate for ingress host {{ $labels.host }} expires in less than 14 days. Check cert-manager renewal."
              }
            }
          ]
        },
        {
          name = "custom-cilium"
          rules = [
            {
              alert = "CiliumAgentNotReady"
              expr  = "cilium_unreachable_nodes > 0"
              for   = "15m"
              labels = {
                severity = "warning"
              }
              annotations = {
                summary     = "Cilium agent on {{ $labels.instance }} has {{ $value }} unreachable nodes"
                description = "Cilium agent reports unreachable nodes, indicating network connectivity issues in the cluster mesh."
              }
            },
            {
              alert = "CiliumEndpointNotReady"
              expr  = "cilium_endpoint_state{endpoint_state=\"not-ready\"} > 0"
              for   = "10m"
              labels = {
                severity = "warning"
              }
              annotations = {
                summary     = "Cilium has {{ $value }} not-ready endpoints on {{ $labels.instance }}"
                description = "Endpoints in not-ready state indicate pods that cannot communicate via Cilium. Check cilium-agent logs."
              }
            },
            {
              alert = "CiliumPolicyImportErrors"
              expr  = "increase(cilium_policy_import_errors_total[5m]) > 0"
              for   = "0m"
              labels = {
                severity = "warning"
              }
              annotations = {
                summary     = "Cilium policy import errors on {{ $labels.instance }}"
                description = "Cilium failed to import network policies. Check policy syntax and cilium-agent logs."
              }
            }
          ]
        },
        {
          name = "custom-nfs"
          rules = [
            {
              alert = "NFSMountStale"
              expr  = "node_filesystem_readonly{fstype=\"nfs4\"} == 1"
              for   = "5m"
              labels = {
                severity = "critical"
              }
              annotations = {
                summary     = "NFS mount {{ $labels.mountpoint }} on {{ $labels.instance }} is read-only/stale"
                description = "NFS mount at {{ $labels.mountpoint }} on node {{ $labels.instance }} is in read-only state. This typically indicates a stale NFS mount — the NFS server may be unreachable."
              }
            },
            {
              alert = "NFSMountHighLatency"
              expr  = "rate(node_nfs_rpc_retransmissions_total[5m]) > 0.1"
              for   = "10m"
              labels = {
                severity = "warning"
              }
              annotations = {
                summary     = "High NFS RPC retransmissions on {{ $labels.instance }}"
                description = "Node {{ $labels.instance }} is experiencing NFS RPC retransmissions, indicating network issues or NFS server load."
              }
            }
          ]
        },
        {
          name = "custom-node"
          rules = [
            {
              alert = "KubeNodeUnschedulable"
              # A cordoned node is a STANDING CONDITION, not an event: nothing re-raises it,
              # and kube-prometheus ships no rule for it, so the estate had no way to report
              # one. On 2026-09-19 nlk8s-node01 rejoined the cluster cordoned after a
              # pve01 reboot and stayed that way for 32h. The three surviving workers ran at
              # 88/95/99% memory REQUESTS against 60/81/65% actual usage, so the cluster was
              # request-bound with a quarter of its reservation pool switched off, and a
              # single-replica rollout could no longer surge. Same class as the worker that
              # sat powered off for 19 days (IFRNLLEI01PRD-2684).
              # 30m is deliberately longer than a drain for a kubeadm upgrade or a PVE
              # migration, so planned maintenance does not alert.
              expr = "kube_node_spec_unschedulable == 1"
              for  = "30m"
              labels = {
                severity = "warning"
              }
              annotations = {
                summary     = "Node {{ $labels.node }} has been unschedulable for 30m"
                description = "{{ $labels.node }} is cordoned (SchedulingDisabled) and has been for over 30 minutes. If no drain is in progress, uncordon it - capacity is silently removed from the cluster while the remaining nodes absorb its share of requests, and nothing else reports this. Remedy: kubectl uncordon {{ $labels.node }}"
              }
            }
          ]
        },
        {
          name = "custom-apps"
          rules = [
            {
              alert = "ArgocdAppDegraded"
              expr  = "argocd_app_info{health_status!=\"Healthy\",health_status!=\"Progressing\"} == 1"
              for   = "10m"
              labels = {
                severity = "warning"
              }
              annotations = {
                summary     = "ArgoCD app {{ $labels.name }} health is {{ $labels.health_status }}"
                description = "ArgoCD application {{ $labels.name }} has been in {{ $labels.health_status }} state for more than 10 minutes."
              }
            },
            {
              alert = "ArgocdAppOutOfSync"
              expr  = "argocd_app_info{sync_status=\"OutOfSync\"} == 1"
              for   = "30m"
              labels = {
                severity = "warning"
              }
              annotations = {
                summary     = "ArgoCD app {{ $labels.name }} is OutOfSync for >30 minutes"
                description = "ArgoCD application {{ $labels.name }} has been OutOfSync for more than 30 minutes. Check if auto-sync is failing."
              }
            },
            {
              # OMOIKANE-1657 — the 2026-08-22 incident detector. An app
              # whose syncPolicy.automated block is removed reads
              # Synced/Healthy while merges silently stop deploying; the
              # OutOfSync rule above is structurally blind to that until
              # the next merge. The autosync_enabled label was verified
              # LIVE on the controller's :8082/metrics (argo-cd 7.7.10)
              # before this rule was written — never author a selector
              # against an unverified label. 15m 'for': a deliberate
              # minutes-long pause stays quiet, a forgotten one pages.
              alert = "ArgocdAppAutoSyncDisabled"
              expr  = "argocd_app_info{autosync_enabled=\"false\"} == 1"
              for   = "15m"
              labels = {
                severity = "warning"
              }
              annotations = {
                summary     = "ArgoCD app {{ $labels.name }} has auto-sync DISABLED"
                description = "ArgoCD application {{ $labels.name }} has had automated sync disabled for more than 15 minutes. Merges build and pin-bump but nothing deploys, while the app still reads Synced/Healthy. If the pause was deliberate, finish it: kubectl apply -f the app's git manifest restores the declared syncPolicy (OMOIKANE-1657)."
              }
            },
            {
              alert = "HighPodRestartRate"
              expr  = "increase(kube_pod_container_status_restarts_total[1h]) > 5"
              for   = "0m"
              labels = {
                severity = "warning"
              }
              annotations = {
                summary     = "Pod {{ $labels.pod }} ({{ $labels.namespace }}) restarted {{ $value }} times in 1h"
                description = "Container {{ $labels.container }} in pod {{ $labels.pod }} namespace {{ $labels.namespace }} has restarted {{ $value }} times in the last hour. Investigate logs for crash reason."
              }
            },
            {
              alert = "PodCrashLoopBackOff"
              expr  = "max_over_time(kube_pod_container_status_waiting_reason{reason=\"CrashLoopBackOff\"}[5m]) == 1"
              for   = "5m"
              labels = {
                severity = "critical"
              }
              annotations = {
                summary     = "Pod {{ $labels.pod }} ({{ $labels.namespace }}) is in CrashLoopBackOff"
                description = "Container {{ $labels.container }} in pod {{ $labels.pod }} namespace {{ $labels.namespace }} has been in CrashLoopBackOff for more than 10 minutes. Check container logs for the crash reason."
              }
            }
          ]
        },
        {
          # Replaces the chart's rule of the same name (defaultRules.disabled in main.tf). Both
          # sides are reduced to one series per pod first, so a cluster whose two Prometheus
          # replicas both remote_write here is counted by its pods and not by its series
          # (IFRNLLEI01PRD-3045). On a single Prometheus it evaluates exactly as the chart's does.
          name = "custom-alertmanager"
          rules = [
            {
              alert = "AlertmanagerMembersInconsistent"
              expr  = "max by (namespace, service, cluster, job, pod) (max_over_time(alertmanager_cluster_members{job=\"monitoring-kube-prometheus-alertmanager\",container=\"alertmanager\",namespace=\"monitoring\"}[5m])) < on (namespace, service, cluster) group_left () count by (namespace, service, cluster) (max by (namespace, service, cluster, pod) (max_over_time(alertmanager_cluster_members{job=\"monitoring-kube-prometheus-alertmanager\",container=\"alertmanager\",namespace=\"monitoring\"}[5m])))"
              for   = "15m"
              labels = {
                severity = "critical"
              }
              annotations = {
                summary     = "A member of an Alertmanager cluster has not found all other cluster members."
                description = "Alertmanager {{ $labels.namespace }}/{{ $labels.pod }} has only found {{ $value }} members of the {{ $labels.job }} cluster."
                runbook_url = "https://runbooks.prometheus-operator.dev/runbooks/alertmanager/alertmanagermembersinconsistent"
              }
            }
          ]
        },
        {
          # Replace the chart's three rules of the same names (defaultRules.disabled in
          # main.tf). The only difference is prometheus_replica in the `without` lists: a
          # cluster whose two Prometheus replicas both remote_write here has every
          # kube_resourcequota series twice, and the chart's join then fails on duplicate
          # series instead of evaluating. On a single Prometheus the label is absent and
          # these evaluate exactly as the chart's do.
          name = "custom-quota"
          rules = [
            {
              alert = "KubeQuotaAlmostFull"
              expr  = "max without (instance, job, type, prometheus_replica) (kube_resourcequota{job=\"kube-state-metrics\",type=\"used\"}) / on (cluster, namespace, resource, resourcequota) group_left () (max without (instance, job, type, prometheus_replica) (kube_resourcequota{job=\"kube-state-metrics\",type=\"hard\"}) > 0) > 0.9 < 1"
              for   = "15m"
              labels = {
                severity = "info"
              }
              annotations = {
                summary     = "Namespace quota is going to be full."
                description = "Namespace {{ $labels.namespace }} is using {{ $value | humanizePercentage }} of its {{ $labels.resource }} quota on cluster {{ $labels.cluster }}."
                runbook_url = "https://runbooks.prometheus-operator.dev/runbooks/kubernetes/kubequotaalmostfull"
              }
            },
            {
              alert = "KubeQuotaFullyUsed"
              expr  = "max without (instance, job, type, prometheus_replica) (kube_resourcequota{job=\"kube-state-metrics\",type=\"used\"}) / on (cluster, namespace, resource, resourcequota) group_left () (max without (instance, job, type, prometheus_replica) (kube_resourcequota{job=\"kube-state-metrics\",type=\"hard\"}) > 0) == 1"
              for   = "15m"
              labels = {
                severity = "info"
              }
              annotations = {
                summary     = "Namespace quota is fully used."
                description = "Namespace {{ $labels.namespace }} is using {{ $value | humanizePercentage }} of its {{ $labels.resource }} quota on cluster {{ $labels.cluster }}."
                runbook_url = "https://runbooks.prometheus-operator.dev/runbooks/kubernetes/kubequotafullyused"
              }
            },
            {
              alert = "KubeQuotaExceeded"
              expr  = "max without (instance, job, type, prometheus_replica) (kube_resourcequota{job=\"kube-state-metrics\",type=\"used\"}) / on (cluster, namespace, resource, resourcequota) group_left () (max without (instance, job, type, prometheus_replica) (kube_resourcequota{job=\"kube-state-metrics\",type=\"hard\"}) > 0) > 1"
              for   = "15m"
              labels = {
                severity = "warning"
              }
              annotations = {
                summary     = "Namespace quota has exceeded the limits."
                description = "Namespace {{ $labels.namespace }} is using {{ $value | humanizePercentage }} of its {{ $labels.resource }} quota on cluster {{ $labels.cluster }}."
                runbook_url = "https://runbooks.prometheus-operator.dev/runbooks/kubernetes/kubequotaexceeded"
              }
            }
          ]
        }
      ]
    }
  }
}
