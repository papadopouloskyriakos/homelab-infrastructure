# =============================================================================
# Monitoring Stack (Prometheus + Grafana)
# =============================================================================
# Deploys kube-prometheus-stack with proper node affinity to keep
# Prometheus and Alertmanager OFF control plane nodes
# =============================================================================

# -----------------------------------------------------------------------------
# ExternalSecret for Grafana Admin Credentials
# -----------------------------------------------------------------------------
# Creates the secret BEFORE Helm release so Grafana can use existingSecret
# -----------------------------------------------------------------------------
resource "kubernetes_manifest" "grafana_admin_credentials" {
  manifest = {
    apiVersion = "external-secrets.io/v1"
    kind       = "ExternalSecret"
    metadata = {
      name      = "monitoring-grafana"
      namespace = "monitoring"
      labels = {
        "app.kubernetes.io/name"      = "grafana"
        "app.kubernetes.io/component" = "admin-secret"
        environment                   = "production"
        "managed-by"                  = "opentofu"
      }
    }
    spec = {
      refreshInterval = "1h"
      secretStoreRef = {
        name = "openbao"
        kind = "ClusterSecretStore"
      }
      target = {
        name           = "monitoring-grafana"
        creationPolicy = "Owner"
        deletionPolicy = "Retain"
      }
      data = [
        {
          secretKey = "admin-user"
          remoteRef = {
            key      = "k8s/monitoring/grafana-credentials"
            property = "admin-user"
          }
        },
        {
          secretKey = "admin-password"
          remoteRef = {
            key      = "k8s/monitoring/grafana-credentials"
            property = "admin-password"
          }
        }
      ]
    }
  }
}

# -----------------------------------------------------------------------------
# ExternalSecret for the Territory Grounder ingest bearer token
# -----------------------------------------------------------------------------
# Materializes k8s Secret `tg-ingest-token` (key `token`) from OpenBao
# secret/k8s/monitoring/tg-ingest, mounted into Alertmanager via
# alertmanagerSpec.secrets for the webhook-tg receiver's Bearer credentials_file.
resource "kubernetes_manifest" "tg_ingest_token" {
  manifest = {
    apiVersion = "external-secrets.io/v1"
    kind       = "ExternalSecret"
    metadata = {
      name      = "tg-ingest-token"
      namespace = "monitoring"
      labels = {
        "app.kubernetes.io/name"      = "territory-grounder"
        "app.kubernetes.io/component" = "ingest-token"
        environment                   = "production"
        "managed-by"                  = "opentofu"
      }
    }
    spec = {
      refreshInterval = "1h"
      secretStoreRef = {
        name = "openbao"
        kind = "ClusterSecretStore"
      }
      target = {
        name           = "tg-ingest-token"
        creationPolicy = "Owner"
        deletionPolicy = "Retain"
      }
      data = [
        {
          secretKey = "token"
          remoteRef = {
            key      = "k8s/monitoring/tg-ingest"
            property = "token"
          }
        }
      ]
    }
  }
}

# -----------------------------------------------------------------------------
# ExternalSecret for the finops ledger read-only DB password (Grafana datasource)
# -----------------------------------------------------------------------------
resource "kubernetes_manifest" "grafana_finops_db_ro" {
  manifest = {
    apiVersion = "external-secrets.io/v1"
    kind       = "ExternalSecret"
    metadata = {
      name      = "monitoring-finops-db-ro"
      namespace = "monitoring"
      labels = {
        "app.kubernetes.io/name"      = "grafana"
        "app.kubernetes.io/component" = "finops-datasource"
        environment                   = "production"
        "managed-by"                  = "opentofu"
      }
    }
    spec = {
      refreshInterval = "1h"
      secretStoreRef = {
        name = "openbao"
        kind = "ClusterSecretStore"
      }
      target = {
        name           = "monitoring-finops-db-ro"
        creationPolicy = "Owner"
        deletionPolicy = "Retain"
      }
      data = [
        {
          secretKey = "password"
          remoteRef = {
            key      = "k8s/monitoring/finops-db-ro"
            property = "password"
          }
        }
      ]
    }
  }
}

# -----------------------------------------------------------------------------
# Monitoring Helm Release
# -----------------------------------------------------------------------------
resource "helm_release" "monitoring" {
  name             = "monitoring"
  repository       = "https://prometheus-community.github.io/helm-charts"
  chart            = "kube-prometheus-stack"
  namespace        = "monitoring"
  create_namespace = true
  version          = "79.12.0"
  # 300s is too tight: a values change that rolls grafana's 2 replicas + the full-release
  # `wait` re-check exceeds 300s → atomic rollback (observed 2026-06-24, rev 9 failed/rev 10
  # rollback). 600s gives the readiness wait headroom for any monitoring-stack upgrade.
  timeout         = 600
  wait            = true
  atomic          = true
  cleanup_on_fail = true

  # Ensure ExternalSecret creates the secret first
  depends_on = [kubernetes_manifest.grafana_admin_credentials, kubernetes_manifest.grafana_finops_db_ro]

  values = [
    yamlencode({
      # =========================================================================
      # PROMETHEUS CONFIGURATION
      # =========================================================================
      prometheus = {
        prometheusSpec = {
          replicas = 2

          # etcd scrape cert mounted at /etc/prometheus/secrets/<name>/ for the kubeEtcd
          # serviceMonitor (mTLS to node-IP:2379). Secret created out-of-band (not in git).
          secrets = ["kube-prometheus-stack-etcd-client-cert"]

          # Scrape all ServiceMonitors and PodMonitors (not just release=monitoring)
          serviceMonitorSelector                  = {}
          serviceMonitorSelectorNilUsesHelmValues = false
          serviceMonitorNamespaceSelector         = {}
          podMonitorSelector                      = {}
          podMonitorSelectorNilUsesHelmValues     = false
          podMonitorNamespaceSelector             = {}

          podDisruptionBudget = {
            enabled      = true
            minAvailable = 1
          }

          retention     = "24h"
          retentionSize = "50GB"

          # Thanos sidecar configuration
          thanos = {
            image = "quay.io/thanos/thanos:v0.37.2"
            objectStorageConfig = {
              existingSecret = {
                name = "thanos-objstore-config"
                key  = "objstore.yml"
              }
            }
            resources = {
              requests = {
                cpu    = "50m"
                memory = "128Mi"
              }
              limits = {
                cpu    = "200m"
                memory = "512Mi"
              }
            }
          }

          # External labels for Thanos deduplication
          externalLabels = {
            cluster = "nl"
            site    = "nl"
          }

          replicaExternalLabelName = "prometheus_replica"

          # Right-sized 4Gi->6Gi limit / 2Gi->3Gi request 2026-06-27: replica -1 crash-looped on
          # transient ~2.7x memory spikes past the 4Gi ceiling (8x exit-137 OOMKilled, ~9-min loop);
          # steady working set ~1.6 GiB, head series flat ~310k (no cardinality leak — the identical
          # twin replica -0 held at 0 restarts). The 2026-06-26 NL etcd scrape is a plausible driver.
          resources = {
            requests = {
              cpu    = "500m"
              memory = "3Gi"
            }
            limits = {
              cpu    = "2"
              memory = "6Gi"
            }
          }

          storageSpec = {
            volumeClaimTemplate = {
              spec = {
                storageClassName = "synology-csi-nl-nas01-iscsi-delete"
                accessModes      = ["ReadWriteOnce"]
                resources = {
                  requests = {
                    storage = var.prometheus_storage_size
                  }
                }
              }
            }
          }

          affinity = {
            nodeAffinity = {
              requiredDuringSchedulingIgnoredDuringExecution = {
                nodeSelectorTerms = [{
                  matchExpressions = [{
                    key      = "node-role.kubernetes.io/control-plane"
                    operator = "DoesNotExist"
                  }]
                }]
              }
            }
            podAntiAffinity = {
              preferredDuringSchedulingIgnoredDuringExecution = [{
                weight = 100
                podAffinityTerm = {
                  labelSelector = {
                    matchExpressions = [{
                      key      = "app.kubernetes.io/name"
                      operator = "In"
                      values   = ["prometheus"]
                    }]
                  }
                  topologyKey = "kubernetes.io/hostname"
                }
              }]
            }
          }

          tolerations = []

          # =================================================================
          # Additional Scrape Configs - Network Infrastructure Exporters
          # =================================================================
          additionalScrapeConfigs = [
            # FRR BGP Exporters - Route Reflector VMs
            {
              job_name = "frr-route-reflectors"
              static_configs = [{
                targets = [
                  "10.0.X.X:9342",
                  "10.0.X.X:9342",
                  "10.0.X.X:9342",
                  "10.0.X.X:9342",
                ]
                labels = {
                  role = "route-reflector"
                }
              }]
              relabel_configs = [
                { source_labels = ["__address__"], regex = "192\\.168\\.192\\.3:.*", target_label = "instance", replacement = "nl-rtr01" },
                { source_labels = ["__address__"], regex = "192\\.168\\.192\\.4:.*", target_label = "instance", replacement = "nl-rtr02" },
                { source_labels = ["__address__"], regex = "192\\.168\\.15\\.3:.*", target_label = "instance", replacement = "gr-rtr01" },
                { source_labels = ["__address__"], regex = "192\\.168\\.15\\.4:.*", target_label = "instance", replacement = "gr-rtr02" },
                { source_labels = ["__address__"], regex = "192\\.168\\.192\\..*", target_label = "site", replacement = "nl" },
                { source_labels = ["__address__"], regex = "192\\.168\\.15\\..*", target_label = "site", replacement = "gr" },
              ]
            },
            # FRR BGP Exporters - Edge Nodes
            {
              job_name = "frr-edge-nodes"
              static_configs = [{
                targets = [
                  "10.255.2.11:9342",
                  "10.255.3.11:9342",
                  "10.255.6.11:9342",
                ]
                labels = {
                  role = "edge-node"
                }
              }]
              relabel_configs = [
                { source_labels = ["__address__"], regex = "10\\.255\\.2\\.11:.*", target_label = "instance", replacement = "ch-edge" },
                { source_labels = ["__address__"], regex = "10\\.255\\.2\\.11:.*", target_label = "site", replacement = "ch" },
                { source_labels = ["__address__"], regex = "10\\.255\\.3\\.11:.*", target_label = "instance", replacement = "no-edge" },
                { source_labels = ["__address__"], regex = "10\\.255\\.3\\.11:.*", target_label = "site", replacement = "no" },
                { source_labels = ["__address__"], regex = "10\\.255\\.6\\.11:.*", target_label = "instance", replacement = "tx-edge" },
                { source_labels = ["__address__"], regex = "10\\.255\\.6\\.11:.*", target_label = "site", replacement = "tx" },
              ]
            },
            # FRR BGP Exporters - Omoikane app DMZ pair (OMOIKANE-1437)
            #
            # These two speak iBGP in AS65000 and have shipped frr_exporter on
            # :9342 all along — they were simply in neither list above, so
            # MeshiBGPPeerDown (expr `frr_bgp_peer_state != 1`, no job selector)
            # could never fire for them: no series, no alert. A rule that cannot
            # express the failure it was written for.
            #
            # Verified live before adding, not inferred from config: dmz01 :9342
            # answers HTTP 200 and serves 9 frr_bgp_peer_state samples right now.
            #
            # instance/site replacements deliberately match the omoikane-node job
            # below (full hostname, site "no") so BGP and disk alerts name these
            # hosts identically.
            {
              job_name = "frr-dmz-nodes"
              static_configs = [{
                targets = [
                  "10.255.4.11:9342", # notrf01dmz01 — omoikane app DMZ
                  "10.255.5.11:9342", # notrf01dmz02 — omoikane app DMZ
                ]
                labels = {
                  role = "dmz-node"
                }
              }]
              relabel_configs = [
                { source_labels = ["__address__"], regex = "10\\.255\\.4\\.11:.*", target_label = "instance", replacement = "notrf01dmz01" },
                { source_labels = ["__address__"], regex = "10\\.255\\.5\\.11:.*", target_label = "instance", replacement = "notrf01dmz02" },
                { source_labels = ["__address__"], regex = "10\\.255\\.[45]\\..*", target_label = "site", replacement = "no" },
              ]
            },
            # IPsec Exporters - Edge Nodes
            {
              job_name = "ipsec-edge-nodes"
              static_configs = [{
                targets = [
                  "10.255.2.11:9536",
                  "10.255.3.11:9536",
                  "10.255.6.11:9536",
                ]
                labels = {
                  role = "ipsec-gateway"
                }
              }]
              relabel_configs = [
                { source_labels = ["__address__"], regex = "10\\.255\\.2\\.11:.*", target_label = "instance", replacement = "ch-edge" },
                { source_labels = ["__address__"], regex = "10\\.255\\.2\\.11:.*", target_label = "site", replacement = "ch" },
                { source_labels = ["__address__"], regex = "10\\.255\\.3\\.11:.*", target_label = "instance", replacement = "no-edge" },
                { source_labels = ["__address__"], regex = "10\\.255\\.3\\.11:.*", target_label = "site", replacement = "no" },
                { source_labels = ["__address__"], regex = "10\\.255\\.6\\.11:.*", target_label = "instance", replacement = "tx-edge" },
                { source_labels = ["__address__"], regex = "10\\.255\\.6\\.11:.*", target_label = "site", replacement = "tx" },
              ]
            },
            # SNMP Exporter - Cisco ASA Firewall (local site only)
            {
              job_name        = "snmp-asa"
              scrape_interval = "60s"
              scrape_timeout  = "55s"
              metrics_path    = "/snmp"
              params = {
                module = ["cisco_asa"]
                auth   = ["asa_v2"]
              }
              static_configs = [{
                targets = ["10.0.X.X"] # NL ASA only - GR cluster scrapes its own ASA
              }]
              relabel_configs = [
                { source_labels = ["__address__"], target_label = "__param_target" },
                { source_labels = ["__param_target"], target_label = "instance" },
                { target_label = "device", replacement = "nlfw01" },
                { target_label = "site", replacement = "nl" },
                { target_label = "__address__", replacement = "snmp-exporter.monitoring.svc:9116" },
              ]
            },
            # Node Exporter - Edge/DMZ Hosts
            {
              job_name = "node-exporter-edge"
              static_configs = [{
                targets = [
                  "10.0.X.X:9100", # nldmz01 - NL DMZ Docker host
                  "10.0.X.X:9100",  # grdmz01 - GR DMZ Docker host
                  "10.255.2.11:9100",    # chzrh01vps01 - CH VPS edge proxy
                  "10.255.3.11:9100",    # notrf01vps01 - NO VPS edge proxy
                  "10.255.6.11:9100",    # txhou01vps01 - TX VPS edge proxy
                ]
                labels = {
                  role = "edge-host"
                }
              }]
              relabel_configs = [
                # Instance names
                { source_labels = ["__address__"], regex = "192\\.168\\.192\\.10:.*", target_label = "instance", replacement = "nldmz01" },
                { source_labels = ["__address__"], regex = "192\\.168\\.15\\.10:.*", target_label = "instance", replacement = "grdmz01" },
                { source_labels = ["__address__"], regex = "10\\.255\\.2\\.11:.*", target_label = "instance", replacement = "chzrh01vps01" },
                { source_labels = ["__address__"], regex = "10\\.255\\.3\\.11:.*", target_label = "instance", replacement = "notrf01vps01" },
                { source_labels = ["__address__"], regex = "10\\.255\\.6\\.11:.*", target_label = "instance", replacement = "txhou01vps01" },
                # Site labels
                { source_labels = ["__address__"], regex = "192\\.168\\.192\\..*", target_label = "site", replacement = "nl" },
                { source_labels = ["__address__"], regex = "192\\.168\\.15\\..*", target_label = "site", replacement = "gr" },
                { source_labels = ["__address__"], regex = "10\\.255\\.2\\..*", target_label = "site", replacement = "ch" },
                { source_labels = ["__address__"], regex = "10\\.255\\.3\\..*", target_label = "site", replacement = "no" },
                { source_labels = ["__address__"], regex = "10\\.255\\.6\\..*", target_label = "site", replacement = "tx" },
              ]
            },
            # =============================================================
            # ChatOps Infrastructure - LXC Hosts (node_exporter)
            # =============================================================
            {
              job_name = "chatops-node"
              static_configs = [{
                targets = [
                  "10.0.X.X:9100", # nlclaude01 - Claude Code + n8n
                  "10.0.X.X:9100", # nlgpu01 - Ollama + RTX 3090 Ti
                ]
                labels = {
                  role = "chatops"
                }
              }]
              relabel_configs = [
                { source_labels = ["__address__"], regex = "192\\.168\\.181\\.111:.*", target_label = "instance", replacement = "nlclaude01" },
                { source_labels = ["__address__"], regex = "192\\.168\\.181\\.181:.*", target_label = "instance", replacement = "nlgpu01" },
                { source_labels = ["__address__"], regex = "192\\.168\\.181\\..*", target_label = "site", replacement = "nl" },
              ]
            },
            {
              # OMOIKANE-1153 — per-container CPU/memory from cAdvisor,
              # deployed as a sidecar on each DMZ host (daemon repo
              # `cadvisor/compose.yml`, bound on the mesh IP at :8098).
              #
              # Targets and labels MIRROR the `omoikane-node` job below on
              # purpose: the production-only alert rules select on
              # role="omoikane-production", and a cAdvisor job carrying
              # different labels would sit outside every one of them.
              #
              # The bench host is deliberately ABSENT. cAdvisor is not
              # deployed there — nlomktst01 still runs the containerd
              # snapshotter, under which cAdvisor cannot identify containers
              # at all (one unlabelled series). A target for it would scrape
              # a port with nothing behind it and read as permanently down.
              job_name = "omoikane-cadvisor"
              static_configs = [
                {
                  targets = [
                    "10.255.4.11:8098", # notrf01dmz01 — app NL primary
                    "10.255.5.11:8098", # notrf01dmz02 — app NL peer
                    "10.255.7.11:8098", # notrf01dmz03 — YB primary
                    "10.255.8.11:8098", # notrf01dmz04 — YB peer
                  ]
                  labels = {
                    role = "omoikane-production"
                  }
                },
              ]
              relabel_configs = [
                { source_labels = ["__address__"], regex = "10\\.255\\.4\\.11:.*", target_label = "instance", replacement = "notrf01dmz01" },
                { source_labels = ["__address__"], regex = "10\\.255\\.5\\.11:.*", target_label = "instance", replacement = "notrf01dmz02" },
                { source_labels = ["__address__"], regex = "10\\.255\\.7\\.11:.*", target_label = "instance", replacement = "notrf01dmz03" },
                { source_labels = ["__address__"], regex = "10\\.255\\.8\\.11:.*", target_label = "instance", replacement = "notrf01dmz04" },
                { source_labels = ["__address__"], regex = "10\\.255\\..*", target_label = "site", replacement = "no" },
              ]
            },
            {
              job_name = "omoikane-node"
              static_configs = [
                {
                  targets = [
                    "10.255.4.11:9100",    # notrf01dmz01 — app NL primary
                    "10.255.5.11:9100",    # notrf01dmz02 — app NL peer
                    "10.255.7.11:9100",    # notrf01dmz03 — YB primary
                    "10.255.8.11:9100",    # notrf01dmz04 — YB peer + current LEADER
                    "10.0.X.X:9100", # nldmz01 — YB arbitrator (NL)
                  ]
                  labels = {
                    role = "omoikane-production"
                  }
                },
                {
                  targets = [
                    "10.0.X.X:9100", # nlomktst01 — benchmark host
                  ]
                  labels = {
                    role = "omoikane-benchmark"
                  }
                },
              ]
              relabel_configs = [
                { source_labels = ["__address__"], regex = "10\\.255\\.4\\.11:.*", target_label = "instance", replacement = "notrf01dmz01" },
                { source_labels = ["__address__"], regex = "10\\.255\\.5\\.11:.*", target_label = "instance", replacement = "notrf01dmz02" },
                { source_labels = ["__address__"], regex = "10\\.255\\.7\\.11:.*", target_label = "instance", replacement = "notrf01dmz03" },
                { source_labels = ["__address__"], regex = "10\\.255\\.8\\.11:.*", target_label = "instance", replacement = "notrf01dmz04" },
                { source_labels = ["__address__"], regex = "192\\.168\\.192\\.10:.*", target_label = "instance", replacement = "nldmz01" },
                { source_labels = ["__address__"], regex = "192\\.168\\.181\\.30:.*", target_label = "instance", replacement = "nlomktst01" },
                { source_labels = ["__address__"], regex = "10\\.255\\.4\\..*", target_label = "site", replacement = "no" },
                { source_labels = ["__address__"], regex = "10\\.255\\.5\\..*", target_label = "site", replacement = "no" },
                { source_labels = ["__address__"], regex = "10\\.255\\.7\\..*", target_label = "site", replacement = "no" },
                { source_labels = ["__address__"], regex = "10\\.255\\.8\\..*", target_label = "site", replacement = "no" },
                { source_labels = ["__address__"], regex = "192\\.168\\.192\\..*", target_label = "site", replacement = "nl" },
                { source_labels = ["__address__"], regex = "192\\.168\\.181\\..*", target_label = "site", replacement = "nl" },
              ]
            },
            # =============================================================
            # omoikane-daemon — the APPLICATION's own metrics.
            #
            # OMOIKANE-1486 (2026-07-26). The daemon has exposed /metrics on
            # container port 8080 (host 8459) since it was built, and this
            # Prometheus has never scraped it. Only `omoikane-node` existed,
            # which is node_exporter — host CPU/RAM, not the application.
            #
            # The consequence was not theoretical. On 2026-07-25 the
            # embedding backend died and ran ~20 hours with no alert. Part of
            # that was missing instrumentation (fixed in daemon !3155/!3157),
            # but the rest was this: nothing collected what the daemon
            # emitted, so no rule could evaluate and nothing could page.
            # `daemon/monitoring/prometheus-rules-omoikane-daemon.yaml` has
            # been in the repo for months and is loaded by neither cluster.
            #
            # Reachability was verified before adding this, from inside
            # prometheus-monitoring-kube-prometheus-prometheus-0:
            #   wget -qO- http://10.255.4.11:8459/metrics -> 314 omoikane_* series
            #   wget -qO- http://10.255.5.11:8459/metrics -> 314 omoikane_* series
            # Same hosts already scraped on :9100 by omoikane-node, so no
            # firewall change is required.
            #
            # Collection only. No alert rules are activated by this change —
            # see the MR for why those are deliberately separate.
            #
            # 30s interval: the daemon's status prober refreshes every 60s by
            # default (OMOIKANE_STATUS_REFRESH_SECS), so 30s gives two samples
            # per prober pass and keeps `for:` windows meaningful.
            # =============================================================
            {
              job_name        = "omoikane-daemon"
              scrape_interval = "30s"
              metrics_path    = "/metrics"
              static_configs = [
                {
                  targets = [
                    "10.255.4.11:8459", # notrf01dmz01 — app NL primary
                    "10.255.5.11:8459", # notrf01dmz02 — app NL peer
                  ]
                  labels = {
                    role = "omoikane-production"
                  }
                },
              ]
              relabel_configs = [
                { source_labels = ["__address__"], regex = "10\\.255\\.4\\.11:.*", target_label = "instance", replacement = "notrf01dmz01" },
                { source_labels = ["__address__"], regex = "10\\.255\\.5\\.11:.*", target_label = "instance", replacement = "notrf01dmz02" },
                { source_labels = ["__address__"], regex = "10\\.255\\..*", target_label = "site", replacement = "no" },
              ]
            },
            # ChatOps Infrastructure - GPU Metrics (nvidia_gpu_exporter)
            {
              job_name = "chatops-nvidia"
              static_configs = [{
                targets = ["10.0.X.X:9835"]
                labels = {
                  role = "gpu"
                }
              }]
              relabel_configs = [
                { target_label = "instance", replacement = "nlgpu01" },
                { target_label = "site", replacement = "nl" },
              ]
            },
            # ChatOps Infrastructure - HTTP Service Probes (blackbox_exporter)
            {
              job_name        = "chatops-blackbox"
              scrape_interval = "60s"
              scrape_timeout  = "30s"
              metrics_path    = "/probe"
              params = {
                module = ["http_2xx"]
              }
              static_configs = [{
                targets = [
                  "https://matrix.example.net/_matrix/client/versions",
                  "https://gitlab.example.net/explore",
                  "https://youtrack.example.net/api/config",
                  "https://n8n.example.net/healthz",
                  "https://ollama.example.net/api/tags",
                  "https://grafana.example.net/api/health",
                  "https://nl-prometheus.example.net/-/healthy",
                ]
              }]
              relabel_configs = [
                { source_labels = ["__address__"], target_label = "__param_target" },
                { source_labels = ["__param_target"], target_label = "instance" },
                { target_label = "__address__", replacement = "10.0.X.X:9115" },
              ]
            },

            # Omoikane public surfaces — OUTSIDE-IN availability (OMOIKANE-8).
            # Every other omoikane check watches an INTERNAL mesh IP or the
            # daemon's own /metrics; an edge or DMZ outage with a healthy daemon
            # alerts nothing today. This probes the full public path
            # (edge -> DMZ -> daemon) from the blackbox exporter on
            # nlclaude01, egressing to the internet like a real user, so a
            # broken edge trips probe_success even while the daemon is fine.
            # http_2xx follows redirects, so www (301 -> apex) and cv
            # (302 -> login) both resolve to 200. Deliberately NOT wired to the
            # tier=1 SMS surface — these route via Alertmanager -> n8n ->
            # Matrix/YT like the rest of the omoikane rules (page-free).
            {
              job_name        = "omoikane-public"
              scrape_interval = "60s"
              scrape_timeout  = "30s"
              metrics_path    = "/probe"
              params = {
                module = ["http_2xx"]
              }
              static_configs = [
                {
                  targets = [
                    "https://omoikane.coach",
                    "https://www.omoikane.coach",
                    "https://app.omoikane.coach",
                    "https://cv.omoikane.coach",
                  ]
                  labels = {
                    service = "omoikane"
                    env     = "production"
                    site    = "nl"
                  }
                },
                {
                  targets = ["https://beta.omoikane.coach"]
                  labels = {
                    service = "omoikane"
                    env     = "staging"
                    site    = "nl"
                  }
                },
              ]
              relabel_configs = [
                { source_labels = ["__address__"], target_label = "__param_target" },
                { source_labels = ["__param_target"], target_label = "instance" },
                { target_label = "__address__", replacement = "10.0.X.X:9115" },
              ]
            },

            # CrowdSec Security Metrics
            {
              job_name = "crowdsec"
              static_configs = [{
                targets = [
                  "10.0.X.X:6060", # nldmz01
                  "10.0.X.X:6060",  # grdmz01
                  "10.255.2.11:6060",    # chzrh01vps01
                  "10.255.3.11:6060",    # notrf01vps01
                  "10.255.6.11:6060",    # txhou01vps01
                ]
                labels = {
                  role = "security"
                }
              }]
              relabel_configs = [
                { source_labels = ["__address__"], regex = "192\\.168\\.192\\.10:.*", target_label = "instance", replacement = "nldmz01" },
                { source_labels = ["__address__"], regex = "192\\.168\\.15\\.10:.*", target_label = "instance", replacement = "grdmz01" },
                { source_labels = ["__address__"], regex = "10\\.255\\.2\\.11:.*", target_label = "instance", replacement = "chzrh01vps01" },
                { source_labels = ["__address__"], regex = "10\\.255\\.3\\.11:.*", target_label = "instance", replacement = "notrf01vps01" },
                { source_labels = ["__address__"], regex = "10\\.255\\.6\\.11:.*", target_label = "instance", replacement = "txhou01vps01" },
                { source_labels = ["__address__"], regex = "192\\.168\\.192\\..*", target_label = "site", replacement = "nl" },
                { source_labels = ["__address__"], regex = "192\\.168\\.15\\..*", target_label = "site", replacement = "gr" },
                { source_labels = ["__address__"], regex = "10\\.255\\.2\\..*", target_label = "site", replacement = "ch" },
                { source_labels = ["__address__"], regex = "10\\.255\\.3\\..*", target_label = "site", replacement = "no" },
                { source_labels = ["__address__"], regex = "10\\.255\\.6\\..*", target_label = "site", replacement = "tx" },
              ]
            },

            # FISHA NFS Stale-FH Exporter — counts NFS4ERR_STALE responses.
            # Per IFRNLLEI01PRD-805. Healthy nfsd should report 0 forever.
            # Service code: native/fisha/nlcl01file{01,02}/scripts/nfs-stale-fh-exporter.py
            {
              job_name = "fisha-nfs-stale-fh"
              static_configs = [{
                targets = [
                  "10.0.X.X:9101", # nlcl01file01
                  "10.0.X.X:9101", # nlcl01file02
                ]
                labels = {
                  role = "nfs-server"
                  site = "nl"
                }
              }]
              relabel_configs = [
                { source_labels = ["__address__"], regex = "192\\.168\\.181\\.155:.*", target_label = "instance", replacement = "nlcl01file01" },
                { source_labels = ["__address__"], regex = "192\\.168\\.181\\.156:.*", target_label = "instance", replacement = "nlcl01file02" },
              ]
            },

            # HAHA (IoT) Pacemaker Cluster — node_exporter + pacemaker_node_standby
            # textfile metric (native/haha/pacemaker-standby-exporter/). Feeds the
            # PacemakerNodeStuckStandby alert so we don't lose another 16h to a
            # forgotten "crm node standby" the next time the weekly playbook fails.
            {
              job_name = "node-exporter-iot-cluster"
              static_configs = [{
                targets = [
                  "10.0.X.X:9100", # nlcl01iot01 — primary (active/standby)
                  "10.0.X.X:9100", # nlcl01iot02 — primary (active/standby)
                  "10.0.X.X:9100", # nlcl01iotarb01 — arbiter (Synology VMM)
                ]
                labels = {
                  role = "iot-cluster"
                  site = "nl"
                }
              }]
              relabel_configs = [
                { source_labels = ["__address__"], regex = "192\\.168\\.181\\.175:.*", target_label = "instance", replacement = "nlcl01iot01" },
                { source_labels = ["__address__"], regex = "192\\.168\\.181\\.176:.*", target_label = "instance", replacement = "nlcl01iot02" },
                { source_labels = ["__address__"], regex = "192\\.168\\.181\\.174:.*", target_label = "instance", replacement = "nlcl01iotarb01" },
              ]
            },
          ]
        }

        service = {
          type     = "NodePort"
          nodePort = 30090
        }
      }

      # =========================================================================
      # ALERTMANAGER CONFIGURATION
      # =========================================================================
      alertmanager = {
        config = {
          global = {
            resolve_timeout = "5m"
          }
          inhibit_rules = [
            {
              source_matchers = ["severity = critical"]
              target_matchers = ["severity =~ warning|info"]
              equal           = ["namespace", "alertname"]
            },
            {
              source_matchers = ["severity = warning"]
              target_matchers = ["severity = info"]
              equal           = ["namespace", "alertname"]
            },
            {
              source_matchers = ["alertname = InfoInhibitor"]
              target_matchers = ["severity = info"]
            }
          ]
          receivers = [
            { name = "null" },
            {
              name = "webhook-n8n"
              webhook_configs = [{
                url           = "https://n8n.example.net/webhook/prometheus-alert"
                send_resolved = true
                max_alerts    = 10
              }]
            },
            # Tier-1 SMS path. Bridge runs on nlclaude01:9106 as a user
            # systemd service, transforms Alertmanager JSON -> Twilio API
            # form-urlencoded with API-Key auth (same pattern as
            # claude-gateway/scripts/freedom-qos-toggle.sh). Refs IFRNLLEI01PRD-802.
            {
              name = "twilio-tier1"
              webhook_configs = [{
                url           = "http://10.0.X.X:9106/alert"
                send_resolved = true
                max_alerts    = 5
              }]
            },
            # Territory Grounder — governed-autonomy SRE agent. Parallel to webhook-n8n (n8n untouched).
            # Posted over HTTPS to the stable ingress hostname (valid Let's Encrypt *.example.net
            # cert — no tls_config needed), which TLS-protects the bearer in transit. Bearer auth: TG's
            # /v1/ingest can't verify an HMAC from Alertmanager, so a per-source static token (OpenBao
            # secret/k8s/monitoring/tg-ingest -> ExternalSecret tg-ingest-token, mounted via
            # alertmanagerSpec.secrets) is presented as a Bearer credentials_file. TG runs mutation OFF —
            # it triages + proposes only.
            {
              name = "webhook-tg"
              webhook_configs = [{
                url           = "https://territory-grounder.example.net/api/v1/ingest/prometheus-alertmanager"
                send_resolved = true
                max_alerts    = 10
                http_config = {
                  authorization = {
                    type             = "Bearer"
                    credentials_file = "/etc/alertmanager/secrets/tg-ingest-token/token"
                  }
                }
              }]
            }
          ]
          route = {
            receiver        = "webhook-n8n"
            group_by        = ["namespace", "alertname"]
            group_wait      = "30s"
            group_interval  = "5m"
            repeat_interval = "4h"
            routes = [
              {
                matchers = ["alertname = Watchdog"]
                receiver = "null"
              },
              {
                matchers = ["alertname = InfoInhibitor"]
                receiver = "null"
              },
              # KubeAPIErrorBudgetBurn — silenced 2026-04-30 (IFRNLLEI01PRD-768).
              # Root cause is nlk8s-ctrl01 etcd fsync stalls under pve01
              # CPU pressure (load avg 25); IFRNLLEI01PRD-704 addressed memory
              # pressure but CPU overcommit is the new bottleneck. No remediation
              # plan in flight — the alert was creating YT/Matrix noise without
              # actionable diagnostics. Re-enable once a remediation plan exists.
              {
                matchers = ["alertname = KubeAPIErrorBudgetBurn"]
                receiver = "null"
              },
              # Territory Grounder — fan actionable alerts to TG in parallel with n8n. Placed AFTER the
              # null routes so Watchdog/InfoInhibitor/KubeAPIErrorBudgetBurn are consumed first and never
              # reach TG.
              #
              # ⚠ CORRECTED 2026-08-03 — this comment previously claimed `continue = true` means the alert
              # "still falls through to the default receiver (n8n)". THAT IS NOT ALERTMANAGER'S ROUTING
              # SEMANTICS. `continue` only allows evaluation to proceed to the NEXT SIBLING route; a
              # parent's own `receiver` fires ONLY when no child route matched at all. Because
              # `severity =~ "warning|critical"` matches essentially every actionable alert, the default
              # `webhook-n8n` became unreachable the moment this route landed (commit 5031322, 2026-07-17).
              #
              # Effect, measured 2026-08-03: for 17 days EVERY warning/critical in the estate reached
              # Territory Grounder ONLY — the documented n8n → Matrix #infra-nl-prod → k8s-triage.sh
              # → YouTrack pipeline received nothing. Found via OmoikaneNodeDiskSpaceLow, which fired
              # continuously for ~22h (notrf01dmz01 root fs 85→92%, 2026-08-02T16:31Z → 2026-08-03T14:31Z)
              # while Alertmanager's /api/v2/alerts held 0 such alerts and YouTrack had 0 triage issues.
              #
              # The explicit webhook-n8n sibling at the END of this list is what actually implements the
              # "parallel to n8n" intent. Do NOT delete it believing the default receiver covers it.
              {
                matchers = ["severity =~ \"warning|critical\""]
                receiver = "webhook-tg"
                continue = true
              },
              # Tier-1 critical alerts → Twilio SMS. `continue = true` here lets evaluation reach the
              # explicit webhook-n8n sibling below (NOT the parent default — see the correction above),
              # so a tier-1 critical still reaches Matrix/YouTrack as well as the phone.
              {
                matchers = ["tier = 1", "severity = critical"]
                receiver = "twilio-tier1"
                continue = true
                # Independent timing — escalate fast, don't wait for the
                # 30s/5m group_wait/group_interval used by the chat path.
                group_wait      = "10s"
                group_interval  = "1m"
                repeat_interval = "1h"
              },
              # The EXPLICIT n8n leg of the fan-out. Terminal (no `continue`) — anything that should also
              # page or reach TG has already matched a sibling above. This route is the ONLY thing that
              # delivers warning/critical alerts to n8n → Matrix → YouTrack triage; it is not redundant
              # with the parent `receiver = "webhook-n8n"`, which is unreachable for these alerts.
              {
                matchers = ["severity =~ \"warning|critical\""]
                receiver = "webhook-n8n"
              }
            ]
          }
        }
        alertmanagerSpec = {
          replicas = 2

          # Mount the TG ingest bearer token (ExternalSecret tg-ingest-token) at
          # /etc/alertmanager/secrets/tg-ingest-token/token for the webhook-tg receiver's credentials_file.
          secrets = ["tg-ingest-token"]

          # Scrape all ServiceMonitors and PodMonitors (not just release=monitoring)
          serviceMonitorSelector                  = {}
          serviceMonitorSelectorNilUsesHelmValues = false
          serviceMonitorNamespaceSelector         = {}
          podMonitorSelector                      = {}
          podMonitorSelectorNilUsesHelmValues     = false
          podMonitorNamespaceSelector             = {}

          podDisruptionBudget = {
            enabled      = true
            minAvailable = 1
          }

          storage = {
            volumeClaimTemplate = {
              spec = {
                storageClassName = "synology-csi-nl-nas01-iscsi-delete"
                accessModes      = ["ReadWriteOnce"]
                resources = {
                  requests = {
                    storage = "10Gi"
                  }
                }
              }
            }
          }

          resources = {
            requests = {
              cpu    = "100m"
              memory = "200Mi"
            }
          }

          affinity = {
            nodeAffinity = {
              requiredDuringSchedulingIgnoredDuringExecution = {
                nodeSelectorTerms = [{
                  matchExpressions = [{
                    key      = "node-role.kubernetes.io/control-plane"
                    operator = "DoesNotExist"
                  }]
                }]
              }
            }
            podAntiAffinity = {
              preferredDuringSchedulingIgnoredDuringExecution = [{
                weight = 100
                podAffinityTerm = {
                  labelSelector = {
                    matchExpressions = [{
                      key      = "app.kubernetes.io/name"
                      operator = "In"
                      values   = ["alertmanager"]
                    }]
                  }
                  topologyKey = "kubernetes.io/hostname"
                }
              }]
            }
          }

          tolerations = []
        }
      }

      # =========================================================================
      # GRAFANA CONFIGURATION (NFS for RWX multi-replica support)
      # =========================================================================
      grafana = {
        replicas = 2

        # Scrape all ServiceMonitors and PodMonitors (not just release=monitoring)
        serviceMonitorSelector                  = {}
        serviceMonitorSelectorNilUsesHelmValues = false
        serviceMonitorNamespaceSelector         = {}
        podMonitorSelector                      = {}
        podMonitorSelectorNilUsesHelmValues     = false
        podMonitorNamespaceSelector             = {}

        podDisruptionBudget = {
          enabled      = true
          minAvailable = 1
        }

        # Use existing secret created by ExternalSecret instead of plaintext password
        admin = {
          existingSecret = "monitoring-grafana"
          userKey        = "admin-user"
          passwordKey    = "admin-password"
        }

        persistence = {
          enabled          = true
          storageClassName = "nfs-client"
          size             = var.grafana_storage_size
        }

        service = {
          type     = "NodePort"
          nodePort = 30000
        }

        "grafana.ini" = {
          security = {
            allow_embedding                  = true
            content_security_policy          = true
            content_security_policy_template = "script-src 'self' 'unsafe-eval' 'unsafe-inline' 'strict-dynamic' $NONCE;object-src 'none';font-src 'self';style-src 'self' 'unsafe-inline' blob:;img-src * data:;base-uri 'self';connect-src 'self' grafana.com ws://$ROOT_PATH wss://$ROOT_PATH;manifest-src 'self';media-src 'none';form-action 'self';frame-ancestors 'self' https://matrix.example.net vector://vector;"
          }
          "auth.anonymous" = {
            enabled  = true
            org_name = "Main Org."
            org_role = "Viewer"
          }
        }

        affinity = {
          nodeAffinity = {
            requiredDuringSchedulingIgnoredDuringExecution = {
              nodeSelectorTerms = [{
                matchExpressions = [{
                  key      = "node-role.kubernetes.io/control-plane"
                  operator = "DoesNotExist"
                }]
              }]
            }
          }
          podAntiAffinity = {
            preferredDuringSchedulingIgnoredDuringExecution = [{
              weight = 100
              podAffinityTerm = {
                labelSelector = {
                  matchExpressions = [{
                    key      = "app.kubernetes.io/name"
                    operator = "In"
                    values   = ["grafana"]
                  }]
                }
                topologyKey = "kubernetes.io/hostname"
              }
            }]
          }
        }

        tolerations = []

        # Mount the finops read-only DB password (from ExternalSecret) for the mysql datasource
        extraSecretMounts = [
          {
            name       = "finops-db-ro"
            secretName = "monitoring-finops-db-ro"
            mountPath  = "/etc/secrets/finops-db-ro"
            readOnly   = true
          }
        ]

        sidecar = {
          datasources = {
            defaultDatasourceEnabled = false
          }
          # Memory REQUEST only (no limit): a request lifts the dashboard/datasource
          # sidecars out of BestEffort so they aren't first-killed on node OOM (the
          # ContainerOOMKilled at 2026-06-24 04:40). Do NOT add a memory limit — the
          # sidecars load ALL grafana_dashboard configmaps (chart defaults + custom) at
          # startup, a multi-hundred-MB spike; a 192Mi limit cgroup-OOM-killed them and
          # took grafana down (rev 11). No LimitRange in this ns, so this stays uncapped.
          resources = {
            requests = {
              cpu    = "10m"
              memory = "64Mi"
            }
          }
        }

        additionalDataSources = [
          {
            name      = "Prometheus"
            type      = "prometheus"
            uid       = "prometheus"
            url       = "http://thanos-query.monitoring:9090"
            access    = "proxy"
            isDefault = true
            jsonData = {
              httpMethod   = "POST"
              timeInterval = "30s"
            }
          },
          {
            name      = "Loki"
            type      = "loki"
            url       = "http://loki.logging.svc.cluster.local:3100"
            access    = "proxy"
            isDefault = false
            jsonData = {
              maxLines = 1000
            }
          },
          {
            name          = "OpenObserve"
            type          = "prometheus"
            uid           = "openobserve"
            url           = "http://10.0.X.X:5080/api/default/prometheus"
            access        = "proxy"
            isDefault     = false
            basicAuth     = true
            basicAuthUser = "chatops@mail.example.net"
            secureJsonData = {
              basicAuthPassword = "REDACTED"
            }
            jsonData = {
              httpMethod   = "POST"
              timeInterval = "30s"
            }
          },
          {
            name      = "finops-ledger"
            type      = "mysql"
            uid       = "finops-ledger"
            url       = "nlproxysql01.example.net:6033"
            database  = "finops"
            user      = "grafana_ro"
            access    = "proxy"
            isDefault = false
            jsonData = {
              maxOpenConns    = 5
              maxIdleConns    = 2
              connMaxLifetime = 14400
            }
            secureJsonData = {
              password = "$__file{/etc/secrets/finops-db-ro/password}"
            }
          }
        ]
      }

      # =========================================================================
      # KUBE-STATE-METRICS CONFIGURATION
      # =========================================================================
      kube-state-metrics = {
        podDisruptionBudget = {
          enabled      = true
          minAvailable = 1
        }

        affinity = {
          nodeAffinity = {
            requiredDuringSchedulingIgnoredDuringExecution = {
              nodeSelectorTerms = [{
                matchExpressions = [{
                  key      = "node-role.kubernetes.io/control-plane"
                  operator = "DoesNotExist"
                }]
              }]
            }
          }
        }

        tolerations = []
      }

      # =========================================================================
      # PROMETHEUS OPERATOR CONFIGURATION
      # =========================================================================
      prometheusOperator = {
        podDisruptionBudget = {
          enabled      = true
          minAvailable = 1
        }

        affinity = {
          nodeAffinity = {
            requiredDuringSchedulingIgnoredDuringExecution = {
              nodeSelectorTerms = [{
                matchExpressions = [{
                  key      = "node-role.kubernetes.io/control-plane"
                  operator = "DoesNotExist"
                }]
              }]
            }
          }
        }

        tolerations = []
      }

      # =========================================================================
      # NODE EXPORTER - DaemonSet (runs on ALL nodes including control plane)
      # =========================================================================
      prometheus-node-exporter = {
        tolerations = [{
          key      = "node-role.kubernetes.io/control-plane"
          operator = "Exists"
          effect   = "NoSchedule"
        }]
      }

      # =========================================================================
      # ADDITIONAL SETTINGS
      # =========================================================================
      # Disable monitoring for components that can't be scraped:
      # - kubeProxy: Cilium replaces kube-proxy (no pods exist)
      # - kubeControllerManager: binds to 127.0.0.1:10257, not reachable from Prometheus
      # - kubeScheduler: binds to 127.0.0.1:10259, not reachable from Prometheus
      # These components are healthy but their metrics are not exposed to the pod network.
      #
      # kubeEtcd ENABLED 2026-06-26: NL etcd's dedicated metrics port (:2381) is loopback-only,
      # but the client port (:2379) serves /metrics over mTLS and binds the node IP, so we scrape
      # node-IP:2379 with the etcd healthcheck-client cert (secret kube-prometheus-stack-etcd-client-cert,
      # created out-of-band, mounted via prometheusSpec.secrets). Closes the NL etcd monitoring gap
      # (the -863 apiserver/etcd crash-loop was caught by hand because nothing alerted). Enabling
      # kubeEtcd also pulls in the upstream etcd alert rules.
      kubeEtcd = {
        enabled   = true
        endpoints = ["10.0.X.X", "10.0.X.X", "10.0.X.X"]
        service = {
          enabled    = true
          port       = 2379
          targetPort = 2379
        }
        serviceMonitor = {
          scheme             = "https"
          insecureSkipVerify = true
          caFile             = "/etc/prometheus/secrets/kube-prometheus-stack-etcd-client-cert/ca.crt"
          certFile           = "/etc/prometheus/secrets/kube-prometheus-stack-etcd-client-cert/healthcheck-client.crt"
          keyFile            = "/etc/prometheus/secrets/kube-prometheus-stack-etcd-client-cert/healthcheck-client.key"
        }
      }

      kubeControllerManager = {
        enabled = false
      }

      kubeScheduler = {
        enabled = false
      }

      kubeProxy = {
        enabled = false
      }

      # Kubelet: enabled (default). Explicit config forces Helm reconciliation
      # which regenerates the kubelet Service endpoints with current node IPs.
      # Stale endpoints from pre-reIP (192.168.181.x) caused TargetDown alert
      # (IFRNLLEI01PRD-251, firing since 2026-03-14).
      kubelet = {
        enabled = true
        serviceMonitor = {
          interval = "30s"
        }
      }
    })
  ]
}

# -----------------------------------------------------------------------------
# Prometheus Ingress
# -----------------------------------------------------------------------------
resource "kubernetes_ingress_v1" "prometheus" {
  count = var.prometheus_ingress_enabled ? 1 : 0

  metadata {
    name      = "prometheus"
    namespace = "monitoring"
    labels = {
      "app.kubernetes.io/name" = "prometheus"
      environment              = "production"
      "managed-by"             = "opentofu"
      site                     = "nl"
    }
  }

  spec {
    ingress_class_name = "nginx"
    rule {
      host = var.prometheus_hostname
      http {
        path {
          path      = "/"
          path_type = "Prefix"
          backend {
            service {
              name = "monitoring-kube-prometheus-prometheus"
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
