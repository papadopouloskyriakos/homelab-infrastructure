# =============================================================================
# MeshSat Hub OUTSIDE-IN probes + alerts (MESHSAT-944, k8s migration phase 5)
#
# NL-ONLY, mirror-exempt (scripts/k8s-mirror-exempt.txt). Applied at cutover:
# before that auth.meshsat.net has no backend and the down-rule would fire.
#
# Two views of the Hub on notrf01cl01k8s:
#   1. Outside-in: the blackbox exporter on nlclaude01 (10.0.X.X:9115,
#      egresses through the NL ASA WAN, which the edge Tier 5a allowlist admits)
#      probes the four public legs through the real path: Cloudflare DNS ->
#      VPS HAProxy -> notrf01 relay -> ingress / NATS / stunnel.
#        https://hub.meshsat.net/healthz          http_2xx
#        https://auth.meshsat.net/-/health/live/  http_2xx (authentik, MeshSat brand)
#        mqtt-hub.meshsat.net:443                 tcp_connect (TLS passthrough to NATS;
#        reticulum.meshsat.net:443                 a TLS handshake needs a bridge client
#                                                  certificate, so TCP reachability is
#                                                  what an outside probe can assert)
#   2. Inside-out: the Hub's own /metrics reach this Prometheus through the
#      notrf01 -> NL remote-write stream (only *_bucket and recording-rule series
#      are dropped): meshsat_hub_dependency_up, meshsat_hub_leader, dbwrap retry
#      counters.
#
# Routing: Alertmanager -> n8n -> Matrix + YouTrack, no tier=1 SMS (same as
# the omoikane public-surface rules). Negative control done at authoring per
# the plan: probe_success is 1 for a live surface and 0 for an unreachable one;
# the absent() guards cover a dead exporter or a filtered stream.
# =============================================================================

resource "kubernetes_manifest" "meshsat_hub_public_scrape" {
  manifest = {
    apiVersion = "monitoring.coreos.com/v1alpha1"
    kind       = "ScrapeConfig"
    metadata = {
      name      = "meshsat-hub-public"
      namespace = "monitoring"
      labels = {
        "app.kubernetes.io/part-of" = "kube-prometheus"
        "release"                   = "monitoring"
      }
    }
    spec = {
      jobName        = "meshsat-hub-public"
      scrapeInterval = "60s"
      scrapeTimeout  = "30s"
      metricsPath    = "/probe"
      params = {
        module = ["http_2xx"]
      }
      staticConfigs = [
        {
          targets = [
            "https://hub.meshsat.net/healthz",
            "https://auth.meshsat.net/-/health/live/",
            # The three static sites, for the public status page's Website /
            # Docs / Installer rows (MESHSAT-1134). Each nginx answers /healthz
            # with 200 "OK" (meshsat-website nginx-*.conf); the hostname
            # round-robins the three edges, so the page averages this series
            # over 5m to read the fraction of healthy edges.
            "https://meshsat.net/healthz",
            "https://docs.meshsat.net/healthz",
            "https://get.meshsat.net/healthz",
          ]
          labels = {
            service = "meshsat-hub"
            env     = "production"
            leg     = "https"
          }
        },
      ]
      relabelings = [
        { sourceLabels = ["__address__"], targetLabel = "__param_target" },
        { sourceLabels = ["__param_target"], targetLabel = "instance" },
        { targetLabel = "__address__", replacement = "10.0.X.X:9115" },
      ]
    }
  }
}

resource "kubernetes_manifest" "meshsat_hub_public_tcp_scrape" {
  manifest = {
    apiVersion = "monitoring.coreos.com/v1alpha1"
    kind       = "ScrapeConfig"
    metadata = {
      name      = "meshsat-hub-public-tcp"
      namespace = "monitoring"
      labels = {
        "app.kubernetes.io/part-of" = "kube-prometheus"
        "release"                   = "monitoring"
      }
    }
    spec = {
      jobName        = "meshsat-hub-public"
      scrapeInterval = "60s"
      scrapeTimeout  = "30s"
      metricsPath    = "/probe"
      # Both legs sit behind mTLS, so a plain tcp_connect cannot prove them (and the
      # exporter's tcp_connect prefers IPv6, which the runner cannot route). The two
      # modules live in the blackbox exporter config on nlclaude01 (2026-09-08):
      #   tls_sni_mqtt_hub    - TLS handshake with SNI (NATS, TLS 1.3, cert expiry visible)
      #   tls_hello_reticulum - raw ClientHello with SNI, expects the ServerHello record
      #                         (stunnel, TLS 1.2, aborts without a client certificate)
      staticConfigs = [
        {
          targets = ["mqtt-hub.meshsat.net:443"]
          labels = {
            service = "meshsat-hub"
            env     = "production"
            leg     = "tcp"
            module  = "tls_sni_mqtt_hub"
          }
        },
        {
          targets = ["reticulum.meshsat.net:443"]
          labels = {
            service = "meshsat-hub"
            env     = "production"
            leg     = "tcp"
            module  = "tls_hello_reticulum"
          }
        },
      ]
      relabelings = [
        { sourceLabels = ["__address__"], targetLabel = "__param_target" },
        { sourceLabels = ["module"], targetLabel = "__param_module" },
        { sourceLabels = ["__param_target"], targetLabel = "instance" },
        { targetLabel = "__address__", replacement = "10.0.X.X:9115" },
      ]
    }
  }
}

resource "kubernetes_manifest" "meshsat_hub_alert_rules" {
  manifest = {
    apiVersion = "monitoring.coreos.com/v1"
    kind       = "PrometheusRule"
    metadata = {
      name      = "meshsat-hub-alert-rules"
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
          name     = "meshsat-hub-public-surface"
          interval = "1m"
          rules = [
            {
              alert = "MeshSatHubPublicSurfaceDown"
              expr  = "probe_success{job=\"meshsat-hub-public\",env=\"production\"} == 0"
              for   = "5m"
              labels = {
                severity = "critical"
                service  = "meshsat-hub"
              }
              annotations = {
                summary     = "MeshSat Hub public leg {{ $labels.instance }} is unreachable from the outside (5m)"
                description = "The blackbox exporter on nlclaude01 cannot complete the {{ $labels.leg }} probe of {{ $labels.instance }} through the public path (Cloudflare -> VPS HAProxy -> notrf01 relay -> ingress/NATS/stunnel). Check `show stat` on the VPS HAProxy (backends meshsat_hub / meshsat_auth / meshsat_mqtt / meshsat_reticulum), then the notrf01 edge-relay DaemonSet and ingress-nginx, then the Hub pod. No SMS by design (Matrix/YT only)."
              }
            },
            {
              alert = "MeshSatHubPublicProbeAbsent"
              expr  = "absent(probe_success{job=\"meshsat-hub-public\"})"
              for   = "10m"
              labels = {
                severity = "critical"
                service  = "meshsat-hub"
              }
              annotations = {
                summary     = "MeshSat Hub public-surface probing has stopped (10m)"
                description = "No probe_success series for job=meshsat-hub-public: the blackbox exporter (nlclaude01:9115) is down or the ScrapeConfig was removed. While this is true MeshSatHubPublicSurfaceDown cannot fire."
              }
            },
            {
              alert = "MeshSatHubPublicCertExpiringSoon"
              expr  = "min(probe_ssl_earliest_cert_expiry{job=\"meshsat-hub-public\"}) - time() < 14 * 24 * 3600"
              for   = "1h"
              labels = {
                severity = "warning"
                service  = "meshsat-hub"
              }
              annotations = {
                summary     = "*.meshsat.net TLS certificate expires in under 14 days"
                description = "The wildcard served on the public MeshSat Hub surfaces expires in less than 14 days. Renewal is automatic (Let's Encrypt -> NL cert-manager -> OpenBao -> notrf01 ExternalSecret; the edge has its own ACME copy). If this fired, check the cert-manager PushSecret push-wildcard-meshsat-net and the edge ACME before every leg goes down at once."
              }
            },
          ]
        },
        {
          name     = "meshsat-hub-internal"
          interval = "1m"
          rules = [
            {
              # The database is the Hub's one critical dependency (MR 3 health
              # classes); /readyz already fails on it, this is the alert.
              alert = "MeshSatHubDatabaseDown"
              expr  = "meshsat_hub_dependency_up{dependency=\"db\"} == 0"
              for   = "5m"
              labels = {
                severity = "critical"
                service  = "meshsat-hub"
              }
              annotations = {
                summary     = "MeshSat Hub cannot reach its database (5m)"
                description = "meshsat_hub_dependency_up{dependency=db} has been 0 for 5m on {{ $labels.instance }}. Check the CNPG cluster meshsat-hub-main (kubectl -n meshsat-hub-db get cluster) and the hub-secrets ExternalSecret."
              }
            },
            {
              # The message bus is NOT a degraded dependency (MESHSAT-1129,
              # owner decision 2026-09-14: alert, do not gate readiness).
              #
              # Every position, message, bridge birth, SMS and SOS reaches the Hub
              # over MQTT. A replica whose bus is down stores nothing and detects
              # no SOS -- and it passes /readyz, because the bus probe is
              # informational, so it keeps taking half the traffic while
              # consuming none of it. That is the shape MESHSAT-1129 found: a
              # broker blip at startup left a pod silent for its whole life.
              #
              # Readiness deliberately stays informational. Gating it would
              # remove BOTH replicas from the Service during a NATS outage and
              # take the whole public API down, including Stripe webhooks and
              # billing that need no broker. So this pages a person instead.
              #
              # The gauge is refreshed on every kubelet readiness call (the info
              # probe runs "metric always, response only if verbose"), so 5m of
              # zeros is five minutes of a replica that cannot hear an SOS.
              alert = "MeshSatHubBusDisconnected"
              expr  = "meshsat_hub_dependency_up{dependency=\"mqtt\"} == 0"
              for   = "5m"
              labels = {
                severity = "critical"
                service  = "meshsat-hub"
                tier     = "1"
                page     = "sms" # a replica that cannot hear an SOS must reach a phone on silent (owner decision 2026-09-14)
              }
              annotations = {
                summary     = "MeshSat Hub replica {{ $labels.instance }} has no message bus (5m)"
                description = "meshsat_hub_dependency_up{dependency=mqtt} has been 0 for 5m on {{ $labels.instance }}. This replica is storing no positions or messages, marking no bridges online, sending no SMS and DETECTING NO SOS, while still passing /readyz and taking traffic. Check the nats StatefulSet (kubectl -n meshsat-hub get sts nats) and the pod's own log for 'bus: mqtt'. The bus reconnects on its own since MESHSAT-1129; if it has not in 5m the broker itself is the problem."
              }
            },
            {
              # Informational dependencies (redis, apprise, ntfy, hawkbit,
              # reticulum_identity, leader_election, bridge_ca_export): degraded,
              # not down. Warning after 15m. mqtt is excluded: it has its own
              # tier-1 rule above, because a Hub with no bus is not degraded.
              alert = "MeshSatHubDependencyDegraded"
              expr  = "meshsat_hub_dependency_up{dependency!~\"db|mqtt\"} == 0"
              for   = "15m"
              labels = {
                severity = "warning"
                service  = "meshsat-hub"
              }
              annotations = {
                summary     = "MeshSat Hub dependency {{ $labels.dependency }} is down (15m)"
                description = "The Hub keeps serving, but {{ $labels.dependency }} has failed its probe for 15m (see /readyz?verbose=1). mqtt = NATS StatefulSet; redis = Redis StatefulSet; bridge_ca_export = the meshsat-bridge-ca Secret writer (RBAC); leader_election = the Lease."
              }
            },
            {
              # Pollers, reapers and retention run on the leader only (MR 12).
              # No leader for 10m means none of them run.
              alert = "MeshSatHubNoLeader"
              expr  = "max(meshsat_hub_leader) == 0"
              for   = "10m"
              labels = {
                severity = "warning"
                service  = "meshsat-hub"
              }
              annotations = {
                summary     = "No MeshSat Hub replica holds the leader Lease (10m)"
                description = "meshsat_hub_leader is 0 on every replica: the Kubernetes Lease election is failing (RBAC on leases in namespace meshsat-hub, or the API server). Leader-only singletons (OTS poller, credit poller, reapers, audit retention, alert evaluator) are not running."
              }
            },
            {
              # The Incident 20a shape: transient DB errors that never resolve.
              alert = "MeshSatHubDBRetriesExhausted"
              expr  = "increase(meshsat_hub_db_retries_exhausted_total[10m]) > 0"
              for   = "0m"
              labels = {
                severity = "warning"
                service  = "meshsat-hub"
              }
              annotations = {
                summary     = "MeshSat Hub gave up on a database operation after its retry budget"
                description = "meshsat_hub_db_retries_exhausted_total increased in the last 10m (reason {{ $labels.reason }}). A transient error persisted past HUB_DB_RETRY_MAX_ATTEMPTS. Check the CNPG primary (switchover in progress?) and the Hub logs for the operation name."
              }
            },
            {
              # Negative control for the whole inside-out view (plan item 8): if
              # the Hub series stop arriving over remote-write, every rule above
              # goes blind rather than firing.
              alert = "MeshSatHubMetricsAbsent"
              expr  = "absent(meshsat_hub_dependency_up)"
              for   = "10m"
              labels = {
                severity = "warning"
                service  = "meshsat-hub"
              }
              annotations = {
                summary     = "No MeshSat Hub metrics are arriving (10m)"
                description = "meshsat_hub_dependency_up is absent from this Prometheus. Either the Hub Deployment is scaled to 0, the ServiceMonitor meshsat-hub in the notrf01 monitoring namespace is not scraping (bearer token Secret meshsat-hub-metrics-token), or the notrf01 -> NL remote-write stream is down. While this is true the meshsat-hub-internal rules cannot fire."
              }
            },
            {
              # A tenant's CoT is going nowhere and only they are affected, so this is a
              # warning rather than a page: their own TAK server is refusing the Hub or has
              # gone away, which is a configuration problem somebody has to tell them about.
              #
              # Why it exists: until MESHSAT-1066 this failed SILENTLY. Under TLS 1.3 the
              # client certificate is sent after the server's Finished, so the dial returned
              # nil, the first write landed in the kernel buffer and returned nil, and the Hub
              # logged "opened a CoT connection" for a peer that had already rejected it. Four
              # refusals at a customer's server produced zero warnings. This counter is the
              # signal that defect had no way to raise.
              #
              # kind is hosted or external -- DERIVED, never the per-tenant instance label, so
              # the series count does not grow with the customer count. All six kind/reason
              # pairs are materialised at Hub startup, because an absent series cannot fire a
              # rate rule.
              alert = "MeshSatTAKForwardFailing"
              expr  = "increase(meshsat_hub_takhosted_forward_failed_total[15m]) > 0"
              for   = "0m"
              labels = {
                severity = "warning"
                service  = "meshsat-hub"
              }
              annotations = {
                summary     = "MeshSat CoT is not reaching a {{ $labels.kind }} TAK server ({{ $labels.reason }})"
                description = "Cursor-on-Target events failed to reach a tenant TAK server in the last 15m, reason {{ $labels.reason }}, kind {{ $labels.kind }}. Their kit is still reporting to the Hub -- only the forward is lost, so the tenant sees an empty map rather than an error. reason=refused usually means the client certificate pasted into Settings -> Integrations is not one their server trusts; the Hub logs 'refused this Hub' with the TLS reason, so grep the lease-holder pod for takhosted. reason=dial means the host or port is wrong or unreachable from the cluster. reason=write means an established connection died. For kind=hosted this is ours to fix rather than theirs: check the TakInstance and its pod in meshsat-tak."
              }
            },
          ]
        },
      ]
    }
  }
}

# =============================================================================
# PER-EDGE probes + alerts (IFRNLLEI01PRD-2833, 2026-09-11)
#
# WHY THIS EXISTS, and why the rules above were not enough.
#
# (History, 2026-09-11.) hub/auth/mqtt-hub.meshsat.net each resolved to ALL THREE
# VPS edges at the time. Since 1 December 2026 (MESHSAT-1948) hub and auth resolve
# to the two EU edges only and txhou01vps01 refuses them before TLS, so their legs
# are in meshsat_eu_edge_legs below; mqtt-hub and rns are still on all three. The probes
# above target the HOSTNAME, so each scrape lands on one edge at random. When
# txhou01vps01 lost its IPsec tunnels to notrf01 on 2026-09-11 05:55, its
# haproxy began silent-dropping every request for those three names
# (`http-request silent-drop if { nbsrv(meshsat_hub) eq 0 }`) — and
# probe_success went to 0 on roughly a third of scrapes and never 0
# continuously, so MeshSatHubPublicSurfaceDown (for: 5m) could not fire. The
# rule was correct; the target set was the bug.
#
# Cost while it was invisible: a third of all public traffic dropped with no
# HTTP response, a third of Stripe's webhook deliveries lost (confirmed by
# Stripe's own pending_webhooks counter — a customer could cancel and stay on a
# paid plan), and a third of bridge MQTT connections refused. Measured, not
# estimated: 0/6 on the dead edge, 6/6 on each of the others.
#
# So: probe each edge ADDRESS directly, with the SNI and Host header the VPS
# haproxy routes on. The hostname probes above stay — they answer the different
# question "can a real client reach the service at all".
# =============================================================================

locals {
  # The three VPS edges behind every meshsat.net public name.
  meshsat_edges = {
    txhou   = "185.121.169.27"
    notrf01 = "198.51.100.X"
    chzrh   = "198.51.100.X"
  }

  # Modules live in the blackbox exporter config on nlclaude01
  # (docker/nlclaude01/blackbox/config.yml). http_hub_edge and
  # http_auth_edge were added for this; tls_sni_mqtt_hub already pinned the SNI
  # so it works unchanged against an address.
  meshsat_edge_legs = {
    # hub and auth moved to meshsat_eu_edge_legs on 1 December 2026 (MESHSAT-1948):
    # txhou01vps01 refuses both names before TLS from that day, so a probe of them
    # there would only ever fire. mqtt-hub and rns are passthrough and stay on all three.
    "mqtt-hub" = { module = "tls_sni_mqtt_hub", target = "%s:443" }

    # The hosted TAK leg (tak = tcp_connect :8089, MESHSAT-1037) is gone: public
    # port 8089 was closed on all three VPS on 11 November 2026 by the owner's
    # decision (MESHSAT-1466). TAK apps no longer reach the Hub from the internet;
    # kits and the MeshSat apps reach TAK through the Hub over MQTT. A probe of a
    # port that is meant to refuse would only ever fire.

    # Public Reticulum (MESHSAT-1555): rns.meshsat.net:4242, the second leg on its
    # own port, opened on all three VPS on 13 October 2026 (frontend rns_in ->
    # backend meshsat_rns -> the workers' relay hostPort 4242 -> the Hub's RNS
    # node). A plain TCP connect, and that is the limit of what it asserts:
    # that the edge accepts 4242 (ufw open, haproxy up, the frontend present, the
    # backend resolving the relay), not that a Reticulum session can be set up.
    # There is nothing else to probe here by design: no TLS at the edge at all,
    # stock clients speak plain HDLC and Reticulum encrypts end to end.
    #
    # Measured before arming (13 October 2026, with the scrape-timeout header):
    # probe_success 1 and probe_ip_protocol 4 on all three edges, 0 on a
    # filtered port (4243) and on an unused one (4299). Until this line existed
    # nothing alerted when an edge stopped accepting 4242.
    #
    # tcp_connect carries no preferred_ip_protocol, which elsewhere means IPv6 and
    # a false failure on this runner. Harmless here because the target is a
    # literal IPv4 address, so there is nothing to resolve. Do not reuse this
    # module against a HOSTNAME without adding the ip4 preference first.
    rns = { module = "tcp_connect", target = "%s:4242" }
  }

  # Names served from the EU edges only (txhou01vps01 refuses them before TLS, the
  # omoikane GDPR rule): probed on notrf01 and chzrh, never on txhou, where a failure
  # is the design. twenty.meshsat.net = the MeshSat Support desk (MESHSAT-1533).
  # hub.meshsat.net and auth.meshsat.net (the Hub's website and sign-in) joined on
  # 1 December 2026 (MESHSAT-1948): customer traffic is not decrypted in the US.
  #
  # 31 December 2026 (operator decision): all three edges carry everything. txhou01vps01
  # serves these names too (the EU-only rule was future preparedness, not an obligation),
  # so the legs below are probed on every edge. The two sets are kept apart so that an
  # edge can be taken out again here FIRST, before it is made to refuse a name.
  meshsat_eu_edges = local.meshsat_edges

  # Edges that are OUT OF SERVICE: still probed (the series and the status page keep their
  # history), but they raise neither MeshSatEdgeDown nor MeshSatEdgeVantagesDisagree,
  # because no client is sent to them. A regular expression over the `edge` label; the
  # empty string excludes nothing. chzrh01vps01 since 31 December 2026: no A records, the
  # /48 not announced, iFog disk at seconds per write (IFRNLLEI01PRD-2822). Set this back
  # to "" in the SAME change that returns its A records, or a dead Swiss edge pages nobody.
  # MeshSatBackendDown is untouched: it needs every edge down, which is still the backend.
  meshsat_edges_out_of_service = "chzrh"
  meshsat_eu_edge_legs = {
    hub    = { module = "http_hub_edge", target = "https://%s/healthz", service = "meshsat-hub" }
    auth   = { module = "http_auth_edge", target = "https://%s/-/health/live/", service = "meshsat-hub" }
    twenty = { module = "http_twenty_edge", target = "https://%s/healthz", service = "meshsat-twenty" }
  }

  meshsat_edge_targets = concat(flatten([
    for edge_name, edge_ip in local.meshsat_edges : [
      for leg_name, leg in local.meshsat_edge_legs : {
        targets = [format(leg.target, edge_ip)]
        labels = {
          service = "meshsat-hub"
          env     = "production"
          edge    = edge_name
          leg     = leg_name
          module  = leg.module
        }
      }
    ]
    ]), flatten([
    for edge_name, edge_ip in local.meshsat_eu_edges : [
      for leg_name, leg in local.meshsat_eu_edge_legs : {
        targets = [format(leg.target, edge_ip)]
        labels = {
          service = leg.service
          env     = "production"
          edge    = edge_name
          leg     = leg_name
          module  = leg.module
        }
      }
    ]
  ]))
}

resource "kubernetes_manifest" "meshsat_edge_scrape" {
  manifest = {
    apiVersion = "monitoring.coreos.com/v1alpha1"
    kind       = "ScrapeConfig"
    metadata = {
      name      = "meshsat-edge"
      namespace = "monitoring"
      labels = {
        "app.kubernetes.io/part-of" = "kube-prometheus"
        "release"                   = "monitoring"
      }
    }
    spec = {
      jobName        = "meshsat-edge"
      scrapeInterval = "60s"
      scrapeTimeout  = "30s"
      metricsPath    = "/probe"
      staticConfigs  = local.meshsat_edge_targets
      relabelings = [
        { sourceLabels = ["__address__"], targetLabel = "__param_target" },
        { sourceLabels = ["module"], targetLabel = "__param_module" },
        { sourceLabels = ["__param_target"], targetLabel = "instance" },
        { targetLabel = "__address__", replacement = "10.0.X.X:9115" },
      ]
    }
  }
}

# The same targets probed from a second site (IFRNLLEI01PRD-3046). The prober above sits on
# nlclaude01 behind the Freedom line; on 11 December 2026 the path between Freedom and the
# Norway provider stayed broken ten minutes longer than the provider's other paths, and
# MeshSatEdgeDown paged by SMS for an edge that Switzerland and Texas were being served by.
# This one is blackbox_exporter 0.30.0 on grclaude01 (systemd unit blackbox-exporter,
# /etc/blackbox_exporter/config.yml = a copy of the NL prober's config: change both together),
# which leaves through the GR line. It is scraped over the NL-GR tunnels, so during an NL-GR
# partition its series go stale and the rules below fall back to the NL prober alone.
resource "kubernetes_manifest" "meshsat_edge_scrape_gr" {
  manifest = {
    apiVersion = "monitoring.coreos.com/v1alpha1"
    kind       = "ScrapeConfig"
    metadata = {
      name      = "meshsat-edge-gr"
      namespace = "monitoring"
      labels = {
        "app.kubernetes.io/part-of" = "kube-prometheus"
        "release"                   = "monitoring"
      }
    }
    spec = {
      jobName        = "meshsat-edge-gr"
      scrapeInterval = "60s"
      scrapeTimeout  = "30s"
      metricsPath    = "/probe"
      staticConfigs  = local.meshsat_edge_targets
      relabelings = [
        { sourceLabels = ["__address__"], targetLabel = "__param_target" },
        { sourceLabels = ["module"], targetLabel = "__param_module" },
        { sourceLabels = ["__param_target"], targetLabel = "instance" },
        { targetLabel = "__address__", replacement = "10.0.X.X:9115" },
      ]
    }
  }
}

resource "kubernetes_manifest" "meshsat_edge_alert_rules" {
  manifest = {
    apiVersion = "monitoring.coreos.com/v1"
    kind       = "PrometheusRule"
    metadata = {
      name      = "meshsat-edge-alert-rules"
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
          name     = "meshsat-edge"
          interval = "1m"
          rules = [
            {
              # The ROOT alert of this group (IFRNLLEI01PRD-2950, 21 October 2026).
              # A leg that fails on EVERY edge at once is not an edge problem: the
              # three VPS share nothing but the Norway backend (the notrf01 relays,
              # ingress-nginx, the Hub and its CNPG primary), so this is notrf01 or
              # the Terrahost network between its hosts. On 21 October 2026 a
              # four-minute packet loss inside Terrahost stalled the notrf01 etcd
              # peer link, the API server on dmz05 died, the hub/tak Postgres
              # primaries restarted and the hub answered 503 behind all three
              # edges for six minutes; the page said "edge txhou is down" and sent
              # the responder to TX's tunnels, which were fine.
              #
              # count by (leg): the twenty leg exists on the two EU edges only, so
              # "every edge" is per leg, never a literal three.
              # for 3m: shorter than the per-edge 5m because this is every customer,
              # longer than the one-minute blips a single edge shows a few times a day.
              #
              # unless ... meshsat-edge-gr: not while the second prober (GR line) completes that
              # leg through any edge. Then the backend is up and it is the NL site that cannot
              # see it; MeshSatEdgeVantagesDisagree says so without a page (IFRNLLEI01PRD-3046).
              alert = "MeshSatBackendDown"
              expr  = "(count by (leg) (probe_success{job=\"meshsat-edge\"} == 0) == count by (leg) (probe_success{job=\"meshsat-edge\"})) unless on (leg) (count by (leg) (probe_success{job=\"meshsat-edge-gr\"} == 1) > 0)"
              for   = "3m"
              labels = {
                severity = "critical"
                service  = "meshsat-hub"
                tier     = "1"
                page     = "sms" # every customer, not a third: at least what one dead edge gets (owner decision 2026-09-14 extended by Plan A of IFRNLLEI01PRD-2950)
              }
              annotations = {
                summary     = "MeshSat {{ $labels.leg }} is down on EVERY edge: the Norway backend, not a VPS (3m)"
                description = <<-EOT
                  The {{ $labels.leg }} probe fails through every edge that serves this leg at the same time (chzrh and notrf01, plus txhou for the legs mqtt-hub and rns). The edges share only the Norway backend, so do not start at a VPS: start at notrf01cl01k8s.

                  Check, in this order: `kubectl --context notrf01 get nodes` (NotReady nodes = the control plane is losing its peers); `kubectl --context notrf01 -n meshsat-hub get pods` and `kubectl --context notrf01 get cluster -A` (hub crash-looping on "postgres REDACTED" = the CNPG primary restarted); the Prometheus series `etcd_network_peer_sent_failures_total{cluster="notrf01"}` and `etcd_server_leader_changes_seen_total{cluster="notrf01"}` (a burst = the etcd peer link between the control-plane nodes, which rides per-pair xfrm tunnels over Terrahost); `rate(node_netstat_Tcp_RetransSegs{cluster="notrf01"}[1m])` per node (a spike on several nodes = the Terrahost network, not us). The relays (`meshsat-edge-relay` DaemonSet, hostPort 8443) and ingress-nginx come after that.

                  On the VPS side you will only see the consequence: `journalctl -u haproxy` shows `backend meshsat_hub has no server available` and the access log shows the probes as `https_in/<NOSRV> ... PR--` (silent-dropped because nbsrv is 0). Post-mortem of the first occurrence: IFRNLLEI01PRD-2950.
                EOT
              }
            },
            {
              # tier 1: this is the failure that hid for hours. One dead edge is
              # a third of customers and a third of Stripe's webhooks, and the
              # service looks fine to anyone who happens to resolve elsewhere.
              #
              # `and on (leg)`: fires only while at least one OTHER edge still
              # serves that leg, so a backend-wide outage raises MeshSatBackendDown
              # alone instead of three edge pages that all point at the wrong host
              # (IFRNLLEI01PRD-2950). When the last edge fails, the pending timers
              # of the earlier ones reset, which is the intent.
              #
              # unless ... meshsat-edge-gr: not while the second prober (GR line) completes this
              # very probe. An edge only NL cannot reach serves everybody else; that is
              # MeshSatEdgeVantagesDisagree, a warning (IFRNLLEI01PRD-3046, 11 December 2026).
              alert = "MeshSatEdgeDown"
              expr  = "(probe_success{job=\"meshsat-edge\",edge!~\"${local.meshsat_edges_out_of_service}\"} == 0 and on (leg) (count by (leg) (probe_success{job=\"meshsat-edge\"} == 1) > 0)) unless on (instance, leg) (probe_success{job=\"meshsat-edge-gr\"} == 1)"
              for   = "5m"
              labels = {
                severity = "critical"
                service  = "meshsat-hub"
                tier     = "1"
                page     = "sms" # a third of customers dropped with no error is worth a phone on silent (owner decision 2026-09-14)
              }
              annotations = {
                summary     = "MeshSat {{ $labels.leg }} probe through edge {{ $labels.edge }} failed 5m while another edge still serves it"
                description = <<-EOT
                  The blackbox exporter cannot complete the {{ $labels.leg }} probe against edge {{ $labels.edge }} ({{ $labels.instance }}) while at least one other edge still serves that leg, so the service looks healthy to anyone who resolves elsewhere. A third of clients are being dropped. (If every edge had failed you would be reading MeshSatBackendDown instead: that one is the Norway backend, this one is this VPS.)

                  Most likely cause: that VPS lost its IPsec tunnels to the notrf01 workers, so `nbsrv(meshsat_hub)` is 0 and haproxy silent-drops every request with no HTTP response at all.

                  Check: `swanctl --list-sas | grep no-dmz` on the VPS — expect six ESTABLISHED. If they are missing, `swanctl --initiate --child no-dmz0N`. Since IFRNLLEI01PRD-2833 charon retries a failed initiate every 60s, so a tunnel that is still down after a few minutes is a new fault, not the old one.
                  Then: `nc -z 10.255.{4,5,10}.11 8443` from the VPS, then the notrf01 edge-relay DaemonSet, then ingress-nginx. For leg rns the relay port is 4242 and the haproxy backend meshsat_rns.
                EOT
              }
            },
            {
              # Negative control: while this fires, neither MeshSatBackendDown nor MeshSatEdgeDown can.
              alert = "MeshSatEdgeProbeAbsent"
              expr  = "absent(probe_success{job=\"meshsat-edge\"})"
              for   = "10m"
              labels = {
                severity = "critical"
                service  = "meshsat-hub"
              }
              annotations = {
                summary     = "Per-edge probing of meshsat.net has stopped (10m)"
                description = "No probe_success series for job=meshsat-edge: the blackbox exporter (nlclaude01:9115) is down, its config lost the http_hub_edge/http_auth_edge modules, or the ScrapeConfig was removed. While this is true a single dead edge is invisible again."
              }
            },
            {
              # The two probers give different answers for the same edge and leg for 10 minutes.
              # NL 0 / GR 1 is what 11 December 2026 looked like: the edge works, one site's
              # line cannot reach it. NL 1 / GR 0 is the mirror image. Neither is a page; both
              # are worth a look, and the label "blind" names the site that cannot see it.
              alert = "MeshSatEdgeVantagesDisagree"
              expr  = "label_replace((probe_success{job=\"meshsat-edge\",edge!~\"${local.meshsat_edges_out_of_service}\"} == 0) and on (instance, leg) (probe_success{job=\"meshsat-edge-gr\"} == 1), \"blind\", \"nl\", \"\", \"\") or label_replace((probe_success{job=\"meshsat-edge-gr\",edge!~\"${local.meshsat_edges_out_of_service}\"} == 0) and on (instance, leg) (probe_success{job=\"meshsat-edge\"} == 1), \"blind\", \"gr\", \"\", \"\")"
              for   = "10m"
              labels = {
                severity = "warning"
                service  = "meshsat-hub"
              }
              annotations = {
                summary     = "MeshSat {{ $labels.leg }} through edge {{ $labels.edge }}: the {{ $labels.blind }} prober cannot reach it, the other one can (10m)"
                description = "The edge serves this leg for one probing site and not for the other, so this is a path between that site's line and the edge's provider, not the edge. MeshSatEdgeDown and MeshSatBackendDown stay quiet while this is the picture. From the blind site: ping and traceroute the edge address, then compare with the same from a VPS."
              }
            },
            {
              # Negative control for the second prober. While it is absent the unless clauses
              # above match nothing, so the paging rules behave exactly as they did with one
              # prober: nothing is lost, the blind spot of 11 December is back.
              alert = "MeshSatEdgeSecondVantageAbsent"
              expr  = "absent(probe_success{job=\"meshsat-edge-gr\"})"
              for   = "15m"
              labels = {
                severity = "warning"
                service  = "meshsat-hub"
              }
              annotations = {
                summary     = "The second MeshSat edge prober (GR) has not reported for 15m"
                description = "No probe_success series for job=meshsat-edge-gr: blackbox-exporter on grclaude01 (10.0.X.X:9115) is down, or the NL Prometheus cannot reach it over the NL-GR tunnels. The edge alerts still work from the NL prober alone, and can again page for an edge only NL cannot reach."
              }
            },
          ]
        },
        {
          name     = "meshsat-hub-billing"
          interval = "1m"
          rules = [
            {
              # tier 1: money arrived that belongs to nobody. Every Checkout
              # session the Hub creates carries metadata[tenant_id], so an
              # unattributed payment means either a session the Hub did not
              # build (a payment link, agentic commerce) or a Stripe payload
              # whose shape moved. Both need a person, and the customer has
              # already been charged.
              #
              # kind="payment" is load-bearing, learned the hard way: the first
              # version of this rule matched the counter unlabelled and fired
              # within MINUTES of being deployed -- three times, for zero-amount
              # subscription events belonging to a probe whose tenant row had
              # been deleted while Stripe was still sending trailing events. No
              # money was involved in any of them. A pager that cries wolf on
              # its first day is worse than no pager, so only money pages; the
              # lifecycle case is the warning below.
              alert = "MeshSatPaymentUnattributed"
              expr  = "increase(meshsat_hub_payments_unattributed_total{kind=\"payment\"}[15m]) > 0"
              for   = "0m"
              labels = {
                severity = "critical"
                service  = "meshsat-hub"
                tier     = "1"
              }
              annotations = {
                summary     = "MeshSat took a payment it could not attribute to a tenant"
                description = "Money was taken and no tenant owns it, so no receipt and no VAT document will be issued for it. List them at GET /api/admin/payments/unmatched and read the audit entries (action payment_unattributed). Do not leave it: a sent invoice takes a number out of a gapless series, so the document has to be issued deliberately once the tenant is known."
              }
            },
            {
              # No money moved: a subscription event named a tenant this Hub does
              # not know, which usually means a subscription outlived the account
              # it was for. Worth seeing, not worth waking anyone.
              alert = "MeshSatSubscriptionWithoutATenant"
              expr  = "increase(meshsat_hub_payments_unattributed_total{kind=\"lifecycle\"}[1h]) > 0"
              for   = "0m"
              labels = {
                severity = "warning"
                service  = "meshsat-hub"
              }
              annotations = {
                summary     = "A Stripe subscription event named a tenant MeshSat does not know"
                description = "A subscription lifecycle event could not be attributed. No money moved, so nobody is owed a document -- but a live subscription may exist in Stripe for an account that no longer does, which will keep billing somebody. Check the audit entries (action payment_unattributed, amount_cents 0) and cancel the subscription in Stripe if the tenant is really gone. Probes that delete a tenant before cancelling in Stripe produce this too."
              }
            },
            {
              alert = "MeshSatPaymentsFailing"
              expr  = "increase(meshsat_hub_payments_failed_total[1h]) > 0"
              for   = "0m"
              labels = {
                severity = "warning"
                service  = "meshsat-hub"
              }
              annotations = {
                summary     = "MeshSat subscription payments are failing"
                description = "One or more invoices failed to collect in the last hour. This does NOT change anyone's plan by design (past_due and unpaid keep their tier — a failing card is Stripe retrying, not a cancellation). Check the Stripe dashboard for the decline reason; Radar Pro is enabled, so a block may be a false positive worth reviewing."
              }
            },
          ]
        },
      ]
    }
  }
}

# =============================================================================
# The Hub's DATABASE BACKUP (IFRNLLEI01PRD-2833, 2026-09-11)
#
# On 2026-09-11 the Hub's only off-node copy of its database went 36 hours stale
# and was found by hand, while the cluster reported:
#
#     ContinuousArchiving=True   Continuous archiving is working
#     LastBackupSucceeded=True   Backup was successful
#
# Both true, both useless: the conditions describe the LAST attempt, not how old
# the newest usable backup is. NL SeaweedFS had filled up, WAL archiving failed
# for hours and then recovered on its own -- and the daily Backup object stayed
# latched in walArchivingFailing, which CNPG never retries AND never releases.
# So even after the storage came back, no backup could start: the next scheduled
# run would have hit the same held slot. It took deleting the stuck object by
# hand. Nothing anywhere would have said so.
#
# Backup AGE is therefore the signal, not backup success. These rules watch the
# age, the leading indicator (archive failures), and the consequence (WAL piling
# up on a node-local volume).
#
# Why this database and not every database: meshsat-hub-main is on
# local-hostpath-retain with no cross-node re-attach, and its pgdata is
# DELIBERATELY excluded from Velero because barman is meant to be the path. The
# copy in s3://cnpg-meshsat-hub is the only one that is not on a single disk.
# The scrape that makes these possible is the PodMonitor in meshsat-hub !149;
# port 9187 was exposed and nothing was reading it.
# =============================================================================

resource "kubernetes_manifest" "meshsat_hub_backup_alert_rules" {
  manifest = {
    apiVersion = "monitoring.coreos.com/v1"
    kind       = "PrometheusRule"
    metadata = {
      name      = "meshsat-hub-backup-alert-rules"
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
          name     = "meshsat-hub-backup"
          interval = "5m"
          rules = [
            {
              # max() because only the PRIMARY reports a real timestamp; the two
              # standbys publish 0, so any other aggregate reads "1970" and this
              # fires constantly.
              alert = "MeshSatHubBackupStale"
              expr  = "time() - max(cnpg_collector_last_available_backup_timestamp{namespace=\"meshsat-hub-db\"}) > 30 * 3600"
              for   = "30m"
              labels = {
                severity = "warning"
                service  = "meshsat-hub"
                scope    = "backup"
              }
              annotations = {
                summary     = "MeshSat Hub's newest database backup is over 30 hours old"
                description = <<-EOT
                  A daily backup has been missed. The cluster's own conditions are not evidence here: LastBackupSucceeded describes the last ATTEMPT and read True throughout the 36-hour gap on 2026-09-11.

                  Check in this order:
                  1. `kubectl --context notrf01 -n meshsat-hub-db get backups` — a Backup latched in `walArchivingFailing` BLOCKS every later one and CNPG never retries or releases it. Delete it and the next backup starts immediately.
                  2. Is the object store accepting writes? A `SeaweedFSNoWritableVolumes` alert naming `cnpg-meshsat-hub` means it is not, and nothing will succeed until that clears.
                  3. Trigger one by hand: apply a `Backup` with `spec.cluster.name: meshsat-hub-main`.
                EOT
              }
            },
            {
              alert = "MeshSatHubBackupVeryStale"
              expr  = "time() - max(cnpg_collector_last_available_backup_timestamp{namespace=\"meshsat-hub-db\"}) > 48 * 3600"
              for   = "30m"
              labels = {
                severity = "critical"
                service  = "meshsat-hub"
                scope    = "backup"
              }
              annotations = {
                summary     = "MeshSat Hub has had no database backup for over 48 hours"
                description = "Two scheduled backups have been missed. pgdata is node-local and deliberately excluded from Velero, so barman to nl-s3 is the ONLY copy of this database that is not on one disk — and it is now two days behind. It holds the receipt and credit-note series, which are legal documents with gapless numbering. Same checks as MeshSatHubBackupStale; if that one has been firing and was not acted on, this is the second ask."
              }
            },
            {
              # The leading indicator. This started at 12:09 on 2026-09-11, hours
              # before anyone looked at backup age.
              alert = "MeshSatHubWALArchiveFailing"
              expr  = "increase(cnpg_pg_stat_archiver_failed_count{namespace=\"meshsat-hub-db\"}[15m]) > 0"
              for   = "15m"
              labels = {
                severity = "warning"
                service  = "meshsat-hub"
                scope    = "backup"
              }
              annotations = {
                summary     = "MeshSat Hub cannot archive its write-ahead log"
                description = "barman-cloud-wal-archive is failing, so the recoverable window has stopped advancing even if the last base backup looks fine. Usually the object store: `PutObject ... (InternalError)` means nl-s3 is refusing writes. PostgreSQL retries on its own and keeps the WAL on the primary's volume meanwhile — see MeshSatHubWALPilingUp for when that becomes the bigger problem."
              }
            },
            {
              # The consequence, and the one with a deadline: unarchived WAL is
              # held on a node-local 10Gi volume that nothing reclaims.
              alert = "MeshSatHubWALPilingUp"
              expr  = "max(cnpg_collector_pg_wal_archive_status{namespace=\"meshsat-hub-db\",value=\"ready\"}) > 20"
              for   = "30m"
              labels = {
                severity = "critical"
                service  = "meshsat-hub"
                scope    = "backup"
              }
              annotations = {
                summary     = "{{ $value }} WAL segments are waiting to be archived on the MeshSat Hub primary"
                description = "WAL that cannot be shipped stays on the primary's volume, which is node-local and 10Gi. If it fills, PostgreSQL stops accepting writes and the Hub stops taking payments and recording positions. Fix the archiving (MeshSatHubWALArchiveFailing) rather than deleting WAL: those segments are the recovery window."
              }
            },
            {
              # Negative control. While this fires, none of the four above can.
              alert = "MeshSatHubBackupMetricsAbsent"
              expr  = "absent(cnpg_collector_last_available_backup_timestamp{namespace=\"meshsat-hub-db\"})"
              for   = "20m"
              labels = {
                severity = "warning"
                service  = "meshsat-hub"
                scope    = "backup"
              }
              annotations = {
                summary     = "MeshSat Hub database metrics have stopped arriving"
                description = "No cnpg_collector series for meshsat-hub-db. The PodMonitor `meshsat-hub-postgres` (meshsat-hub k8s/monitoring/) was removed, the CNPG cluster is gone, or the notrf01 -> NL remote-write stream has stopped. While this is true a stale or failing backup is invisible again, which is the state that let a 36-hour gap go unnoticed."
              }
            },
          ]
        },
      ]
    }
  }
}
