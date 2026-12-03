# =============================================================================
# cert-manager
# =============================================================================
# Role-gated module (NL<->GR mirror campaign, 2026-08-16):
#   - var.acme_issuer_enabled = true  (NL): this cluster RUNS the ACME issuer
#     stack — ClusterIssuer, Cloudflare ExternalSecret, all Certificates, the
#     PushSecret that publishes the wildcard cert to OpenBao, and the AWX RBAC.
#   - var.acme_issuer_enabled = false (GR): this cluster CONSUMES the wildcard
#     cert from OpenBao via an ExternalSecret (pushed by the NL PushSecret).
# CRD ownership is asymmetric-by-history — see var.install_crds.
# =============================================================================
resource "kubernetes_namespace" "cert_manager" {
  metadata {
    name = "cert-manager"
    labels = {
      "app.kubernetes.io/managed-by" = "opentofu"
    }
  }
}

locals {
  # dns01 recursive-nameserver pinning only matters where the ACME issuer runs
  # (self-check of DNS-01 propagation). Helm values cannot be count-gated, so
  # the keys are merged in conditionally. List-expansion form (not an inline
  # `? {..} : {}` conditional) is deliberate: the inline conditional unifies
  # both branches to map(string) and silently stringifies the bool ("true"),
  # while `[{..}] : []` preserves types.
  acme_dns01_values = var.acme_issuer_enabled ? [{
    dns01RecursiveNameservers     = "1.1.1.1:53,1.0.0.1:53"
    dns01RecursiveNameserversOnly = true
  }] : []
}

resource "helm_release" "cert_manager" {
  name       = "cert-manager"
  namespace  = kubernetes_namespace.cert_manager.metadata[0].name
  repository = "https://charts.jetstack.io"
  chart      = "cert-manager"
  version    = var.chart_version
  values = [yamlencode(merge(
    {
      # Modern chart keys (1.15+). `installCRDs` is the deprecated alias and the
      # chart FAILS if it is combined with any crds.* key — never reintroduce it.
      # keep=true is the chart default, pinned explicitly: it stamps
      # `helm.sh/resource-policy: keep` on rendered CRDs, so even a mistaken
      # flip of install_crds true->false cannot make a helm upgrade delete the
      # CRDs (and with them every Certificate/Issuer in the cluster).
      crds = {
        enabled = var.install_crds
        keep    = true
      }
      prometheus = {
        enabled = true
        servicemonitor = {
          enabled   = var.service_monitor_enabled
          namespace = "monitoring"
          labels = {
            release = "monitoring"
          }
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
      webhook = {
        resources = {
          requests = {
            cpu    = "25m"
            memory = "32Mi"
          }
        }
      }
      cainjector = {
        resources = {
          requests = {
            cpu    = "25m"
            memory = "64Mi"
          }
        }
      }
    },
    local.acme_dns01_values...
  ))]
}

# =============================================================================
# Cloudflare API Token (via External Secrets) — ACME issuer role only
# =============================================================================
resource "kubernetes_manifest" "cloudflare_external_secret" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_namespace.cert_manager]
  manifest = {
    apiVersion = "external-secrets.io/v1"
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

# =============================================================================
# ClusterIssuer - Let's Encrypt Production — ACME issuer role only
# =============================================================================
resource "kubernetes_manifest" "letsencrypt_prod" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [helm_release.cert_manager]
  manifest = {
    apiVersion = "cert-manager.io/v1"
    kind       = "ClusterIssuer"
    metadata = {
      name = "letsencrypt-prod"
    }
    spec = {
      acme = {
        server = "https://acme-v02.api.letsencrypt.org/directory"
        email  = var.acme_email
        privateKeySecretRef = {
          name = "letsencrypt-prod-account-key"
        }
        solvers = [
          {
            dns01 = {
              cloudflare = {
                apiTokenSecretRef = {
                  name = "cloudflare-api-token"
                  key  = "api-token"
                }
              }
            }
          }
        ]
      }
    }
  }
}

# =============================================================================
# Wildcard Certificate
# =============================================================================
resource "kubernetes_manifest" "wildcard_cert" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.letsencrypt_prod]
  manifest = {
    apiVersion = "cert-manager.io/v1"
    kind       = "Certificate"
    metadata = {
      name      = "wildcard-nuclearlighters-net"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
    }
    spec = {
      secretName = "wildcard-nuclearlighters-net-tls"
      # New key at every issuance: cert-manager 1.17 defaults to Never, which re-signs the old key.
      privateKey = {
        rotationPolicy = "Always"
      }
      issuerRef = {
        name = "letsencrypt-prod"
        kind = "ClusterIssuer"
      }
      dnsNames = [
        "*.example.net",
        "example.net"
      ]
    }
  }
}

# TEMPORARY (IFRNLLEI01PRD-3024): the same names as wildcard-nuclearlighters-net with an ECDSA
# P-384 key, for the Proxmox / Synology / Pi-hole pre-flight before the shared wildcard changes
# key type. Nothing consumes it unless pointed at it by hand. Removed in Stage 2.
resource "kubernetes_manifest" "wildcard_cert_p384_preflight" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.letsencrypt_prod]
  manifest = {
    apiVersion = "cert-manager.io/v1"
    kind       = "Certificate"
    metadata = {
      name      = "wildcard-nuclearlighters-net-p384-preflight"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
    }
    spec = {
      secretName = "wildcard-nuclearlighters-net-p384-preflight-tls"
      # New key at every issuance: cert-manager 1.17 defaults to Never, which re-signs the old key.
      privateKey = {
        algorithm      = "ECDSA"
        size           = 384
        rotationPolicy = "Always"
      }
      issuerRef = {
        name = "letsencrypt-prod"
        kind = "ClusterIssuer"
      }
      dnsNames = [
        "*.example.net",
        "example.net"
      ]
    }
  }
}

# =============================================================================
# Wildcard Certificate - papadopoulos.tech
# =============================================================================
resource "kubernetes_manifest" "wildcard_cert_papadopoulos_tech" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.letsencrypt_prod]
  manifest = {
    apiVersion = "cert-manager.io/v1"
    kind       = "Certificate"
    metadata = {
      name      = "wildcard-papadopoulos-tech"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
    }
    spec = {
      secretName = "wildcard-papadopoulos-tech-tls"
      # New key at every issuance: cert-manager 1.17 defaults to Never, which re-signs the old key.
      privateKey = {
        algorithm      = "ECDSA"
        size           = 384
        rotationPolicy = "Always"
      }
      issuerRef = {
        name = "letsencrypt-prod"
        kind = "ClusterIssuer"
      }
      dnsNames = [
        "*.papadopoulos.tech",
        "papadopoulos.tech"
      ]
    }
  }
}

# =============================================================================
# Wildcard Certificate - mulecube.com
# =============================================================================
resource "kubernetes_manifest" "wildcard_cert_mulecube_com" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.letsencrypt_prod]
  manifest = {
    apiVersion = "cert-manager.io/v1"
    kind       = "Certificate"
    metadata = {
      name      = "wildcard-mulecube-com"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
    }
    spec = {
      secretName = "wildcard-mulecube-com-tls"
      # New key at every issuance: cert-manager 1.17 defaults to Never, which re-signs the old key.
      privateKey = {
        algorithm      = "ECDSA"
        size           = 384
        rotationPolicy = "Always"
      }
      issuerRef = {
        name = "letsencrypt-prod"
        kind = "ClusterIssuer"
      }
      dnsNames = [
        "*.mulecube.com",
        "mulecube.com"
      ]
    }
  }
}

# =============================================================================
# Wildcard Certificate - cubeos.app
# =============================================================================
resource "kubernetes_manifest" "wildcard_cert_cubeos_app" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.letsencrypt_prod]
  manifest = {
    apiVersion = "cert-manager.io/v1"
    kind       = "Certificate"
    metadata = {
      name      = "wildcard-cubeos-app"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
    }
    spec = {
      secretName = "wildcard-cubeos-app-tls"
      # New key at every issuance: cert-manager 1.17 defaults to Never, which re-signs the old key.
      privateKey = {
        algorithm      = "ECDSA"
        size           = 384
        rotationPolicy = "Always"
      }
      issuerRef = {
        name = "letsencrypt-prod"
        kind = "ClusterIssuer"
      }
      dnsNames = [
        "*.cubeos.app",
        "cubeos.app"
      ]
    }
  }
}

# =============================================================================
# Wildcard Certificate - meshsat.net
# =============================================================================
resource "kubernetes_manifest" "wildcard_cert_meshsat_net" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.letsencrypt_prod]
  manifest = {
    apiVersion = "cert-manager.io/v1"
    kind       = "Certificate"
    metadata = {
      name      = "wildcard-meshsat-net"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
    }
    spec = {
      secretName = "wildcard-meshsat-net-tls"
      # New key at every issuance: cert-manager 1.17 defaults to Never, which re-signs the old key.
      privateKey = {
        rotationPolicy = "Always"
      }
      issuerRef = {
        name = "letsencrypt-prod"
        kind = "ClusterIssuer"
      }
      dnsNames = [
        "*.meshsat.net",
        "meshsat.net"
      ]
    }
  }
}

# =============================================================================
# Wildcard Certificate - meshsat.org
# =============================================================================
resource "kubernetes_manifest" "wildcard_cert_meshsat_org" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.letsencrypt_prod]
  manifest = {
    apiVersion = "cert-manager.io/v1"
    kind       = "Certificate"
    metadata = {
      name      = "wildcard-meshsat-org"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
    }
    spec = {
      secretName = "wildcard-meshsat-org-tls"
      # New key at every issuance: cert-manager 1.17 defaults to Never, which re-signs the old key.
      privateKey = {
        algorithm      = "ECDSA"
        size           = 384
        rotationPolicy = "Always"
      }
      issuerRef = {
        name = "letsencrypt-prod"
        kind = "ClusterIssuer"
      }
      dnsNames = [
        "*.meshsat.org",
        "meshsat.org"
      ]
    }
  }
}

# =============================================================================
# Wildcard Certificate - mulecube.net
# =============================================================================
resource "kubernetes_manifest" "wildcard_cert_mulecube_net" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.letsencrypt_prod]
  manifest = {
    apiVersion = "cert-manager.io/v1"
    kind       = "Certificate"
    metadata = {
      name      = "wildcard-mulecube-net"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
    }
    spec = {
      secretName = "wildcard-mulecube-net-tls"
      # New key at every issuance: cert-manager 1.17 defaults to Never, which re-signs the old key.
      privateKey = {
        algorithm      = "ECDSA"
        size           = 384
        rotationPolicy = "Always"
      }
      issuerRef = {
        name = "letsencrypt-prod"
        kind = "ClusterIssuer"
      }
      dnsNames = [
        "*.mulecube.net",
        "mulecube.net"
      ]
    }
  }
}

# =============================================================================
# Wildcard Certificate - mulecube.org
# =============================================================================
resource "kubernetes_manifest" "wildcard_cert_mulecube_org" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.letsencrypt_prod]
  manifest = {
    apiVersion = "cert-manager.io/v1"
    kind       = "Certificate"
    metadata = {
      name      = "wildcard-mulecube-org"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
    }
    spec = {
      secretName = "wildcard-mulecube-org-tls"
      # New key at every issuance: cert-manager 1.17 defaults to Never, which re-signs the old key.
      privateKey = {
        algorithm      = "ECDSA"
        size           = 384
        rotationPolicy = "Always"
      }
      issuerRef = {
        name = "letsencrypt-prod"
        kind = "ClusterIssuer"
      }
      dnsNames = [
        "*.mulecube.org",
        "mulecube.org"
      ]
    }
  }
}

# =============================================================================
# Wildcard Certificate - mail.example.net
# =============================================================================
resource "kubernetes_manifest" "wildcard_cert_mxmx_email" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.letsencrypt_prod]
  manifest = {
    apiVersion = "cert-manager.io/v1"
    kind       = "Certificate"
    metadata = {
      name      = "wildcard-mxmx-email"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
    }
    spec = {
      secretName = "wildcard-mxmx-email-tls"
      # New key at every issuance: cert-manager 1.17 defaults to Never, which re-signs the old key.
      privateKey = {
        algorithm      = "ECDSA"
        size           = 384
        rotationPolicy = "Always"
      }
      issuerRef = {
        name = "letsencrypt-prod"
        kind = "ClusterIssuer"
      }
      dnsNames = [
        "*.mail.example.net",
        "mail.example.net"
      ]
    }
  }
}

# =============================================================================
# Wildcard Certificate - withelli.com
# =============================================================================
resource "kubernetes_manifest" "wildcard_cert_withelli_com" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.letsencrypt_prod]
  manifest = {
    apiVersion = "cert-manager.io/v1"
    kind       = "Certificate"
    metadata = {
      name      = "wildcard-withelli-com"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
    }
    spec = {
      secretName = "wildcard-withelli-com-tls"
      # New key at every issuance: cert-manager 1.17 defaults to Never, which re-signs the old key.
      privateKey = {
        algorithm      = "ECDSA"
        size           = 384
        rotationPolicy = "Always"
      }
      issuerRef = {
        name = "letsencrypt-prod"
        kind = "ClusterIssuer"
      }
      dnsNames = [
        "*.withelli.com",
        "withelli.com"
      ]
    }
  }
}

# =============================================================================
# Wildcard Certificate - omoikane.coach
# =============================================================================
resource "kubernetes_manifest" "wildcard_cert_omoikane_coach" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.letsencrypt_prod]
  manifest = {
    apiVersion = "cert-manager.io/v1"
    kind       = "Certificate"
    metadata = {
      name      = "wildcard-omoikane-coach"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
    }
    spec = {
      secretName = "wildcard-omoikane-coach-tls"
      # New key at every issuance: these keys sat on the US edge (IFRNLLEI01PRD-2242).
      privateKey = {
        algorithm      = "ECDSA"
        size           = 384
        rotationPolicy = "Always"
      }
      issuerRef = {
        name = "letsencrypt-prod"
        kind = "ClusterIssuer"
      }
      dnsNames = [
        "*.omoikane.coach",
        "omoikane.coach"
      ]
    }
  }
}

# =============================================================================
# Wildcard Certificate - omoikane.careers
# =============================================================================
resource "kubernetes_manifest" "wildcard_cert_omoikane_careers" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.letsencrypt_prod]
  manifest = {
    apiVersion = "cert-manager.io/v1"
    kind       = "Certificate"
    metadata = {
      name      = "wildcard-omoikane-careers"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
    }
    spec = {
      secretName = "wildcard-omoikane-careers-tls"
      # New key at every issuance: these keys sat on the US edge (IFRNLLEI01PRD-2242).
      privateKey = {
        algorithm      = "ECDSA"
        size           = 384
        rotationPolicy = "Always"
      }
      issuerRef = {
        name = "letsencrypt-prod"
        kind = "ClusterIssuer"
      }
      dnsNames = [
        "*.omoikane.careers",
        "omoikane.careers"
      ]
    }
  }
}

# =============================================================================
# Wildcard Certificate - omoikane.nl
# =============================================================================
resource "kubernetes_manifest" "wildcard_cert_omoikane_nl" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.letsencrypt_prod]
  manifest = {
    apiVersion = "cert-manager.io/v1"
    kind       = "Certificate"
    metadata = {
      name      = "wildcard-omoikane-nl"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
    }
    spec = {
      secretName = "wildcard-omoikane-nl-tls"
      # New key at every issuance: these keys sat on the US edge (IFRNLLEI01PRD-2242).
      privateKey = {
        algorithm      = "ECDSA"
        size           = 384
        rotationPolicy = "Always"
      }
      issuerRef = {
        name = "letsencrypt-prod"
        kind = "ClusterIssuer"
      }
      dnsNames = [
        "*.omoikane.nl",
        "omoikane.nl"
      ]
    }
  }
}

# =============================================================================
# Wildcard Certificate - omoikane.tech
# =============================================================================
resource "kubernetes_manifest" "wildcard_cert_omoikane_tech" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.letsencrypt_prod]
  manifest = {
    apiVersion = "cert-manager.io/v1"
    kind       = "Certificate"
    metadata = {
      name      = "wildcard-omoikane-tech"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
    }
    spec = {
      secretName = "wildcard-omoikane-tech-tls"
      # New key at every issuance: these keys sat on the US edge (IFRNLLEI01PRD-2242).
      privateKey = {
        algorithm      = "ECDSA"
        size           = 384
        rotationPolicy = "Always"
      }
      issuerRef = {
        name = "letsencrypt-prod"
        kind = "ClusterIssuer"
      }
      dnsNames = [
        "*.omoikane.tech",
        "omoikane.tech"
      ]
    }
  }
}

# =============================================================================
# Wildcard Certificate - omoikane.gr
# =============================================================================
resource "kubernetes_manifest" "wildcard_cert_omoikane_gr" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.letsencrypt_prod]
  manifest = {
    apiVersion = "cert-manager.io/v1"
    kind       = "Certificate"
    metadata = {
      name      = "wildcard-omoikane-gr"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
    }
    spec = {
      secretName = "wildcard-omoikane-gr-tls"
      # New key at every issuance: these keys sat on the US edge (IFRNLLEI01PRD-2242).
      privateKey = {
        algorithm      = "ECDSA"
        size           = 384
        rotationPolicy = "Always"
      }
      issuerRef = {
        name = "letsencrypt-prod"
        kind = "ClusterIssuer"
      }
      dnsNames = [
        "*.omoikane.gr",
        "omoikane.gr"
      ]
    }
  }
}

# =============================================================================
# RBAC for AWX to read TLS secrets — ACME issuer role only
# =============================================================================
resource "kubernetes_role" "awx_cert_reader" {
  count = var.acme_issuer_enabled ? 1 : 0
  metadata {
    name      = "awx-cert-reader"
    namespace = kubernetes_namespace.cert_manager.metadata[0].name
  }

  rule {
    api_groups = [""]
    resources  = ["secrets"]
    verbs      = ["get", "list"]
  }
}

resource "kubernetes_role_binding" "awx_cert_reader" {
  count = var.acme_issuer_enabled ? 1 : 0
  metadata {
    name      = "awx-cert-reader"
    namespace = kubernetes_namespace.cert_manager.metadata[0].name
  }

  role_ref {
    api_group = "rbac.authorization.k8s.io"
    kind      = "Role"
    name      = kubernetes_role.awx_cert_reader[0].metadata[0].name
  }

  subject {
    kind      = "ServiceAccount"
    name      = "my-awx"
    namespace = "awx"
  }
}

# =============================================================================
# PushSecret - Sync wildcard certs to OpenBao for cross-cluster consumption
# =============================================================================
# NL cert-manager renews wildcard certs. These PushSecrets automatically push
# the renewed cert+key to OpenBao so the GR cluster can pull them via
# ExternalSecret. This closes the automation gap that previously required
# manual cert uploads to OpenBao after each renewal.
#
# OpenBao path: secret/k8s/shared/wildcard-tls -> *.example.net
#
# Prerequisites:
#   - OpenBao policy "external-secrets" must have create/update on
#     secret/data/k8s/shared/*
# =============================================================================

resource "kubernetes_manifest" "pushsecret_wildcard_nuclearlighters" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.wildcard_cert]

  manifest = {
    apiVersion = "external-secrets.io/v1alpha1"
    kind       = "PushSecret"
    metadata = {
      name      = "push-wildcard-nuclearlighters-net"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
      labels = {
        "app.kubernetes.io/component"  = "cert-sync"
        "app.kubernetes.io/managed-by" = "opentofu"
      }
    }
    spec = {
      refreshInterval = "1h"
      secretStoreRefs = [
        {
          name = "openbao"
          kind = "ClusterSecretStore"
        }
      ]
      selector = {
        secret = {
          name = "wildcard-nuclearlighters-net-tls"
        }
      }
      data = [
        {
          match = {
            secretKey = "tls.crt"
            remoteRef = {
              remoteKey = "k8s/shared/wildcard-tls"
              property  = "tls.crt"
            }
          }
        },
        {
          match = {
            secretKey = "tls.key"
            remoteRef = {
              remoteKey = "k8s/shared/wildcard-tls"
              property  = "tls.key"
            }
          }
        }
      ]
    }
  }
}

# OMOIKANE-1623 (2026-08-18): the omoikane platform now runs on the notrf01 k8s
# cluster; its ingress-nginx consumes *.omoikane.coach via an ExternalSecret
# reading k8s/shared/wildcard-omoikane-coach-tls. This PushSecret closes the
# renewal loop: NL cert-manager renews -> OpenBao -> notrf01 ESO -> ingress.
# (The AWX daily cert distribution still feeds the edge VPS HAProxy files.)
resource "kubernetes_manifest" "pushsecret_wildcard_omoikane_coach" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.wildcard_cert]

  manifest = {
    apiVersion = "external-secrets.io/v1alpha1"
    kind       = "PushSecret"
    metadata = {
      name      = "push-wildcard-omoikane-coach"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
      labels = {
        "app.kubernetes.io/component"  = "cert-sync"
        "app.kubernetes.io/managed-by" = "opentofu"
      }
    }
    spec = {
      refreshInterval = "1h"
      secretStoreRefs = [
        {
          name = "openbao"
          kind = "ClusterSecretStore"
        }
      ]
      selector = {
        secret = {
          name = "wildcard-omoikane-coach-tls"
        }
      }
      data = [
        {
          match = {
            secretKey = "tls.crt"
            remoteRef = {
              remoteKey = "k8s/shared/wildcard-omoikane-coach-tls"
              property  = "tls.crt"
            }
          }
        },
        {
          match = {
            secretKey = "tls.key"
            remoteRef = {
              remoteKey = "k8s/shared/wildcard-omoikane-coach-tls"
              property  = "tls.key"
            }
          }
        }
      ]
    }
  }
}

resource "kubernetes_manifest" "cert_territorygrounder_aliases" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.letsencrypt_prod]
  manifest = {
    apiVersion = "cert-manager.io/v1"
    kind       = "Certificate"
    metadata = {
      name      = "territorygrounder-aliases"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
    }
    spec = {
      secretName = "territorygrounder-aliases-tls"
      # New key at every issuance: cert-manager 1.17 defaults to Never, which re-signs the old key.
      privateKey = {
        algorithm      = "ECDSA"
        size           = 384
        rotationPolicy = "Always"
      }
      issuerRef = {
        name = "letsencrypt-prod"
        kind = "ClusterIssuer"
      }
      dnsNames = [
        "territorygrounder.ai", "www.territorygrounder.ai",
        "territorygrounder.dev", "www.territorygrounder.dev",
        "territorygrounder.io", "www.territorygrounder.io",
        "territorygrounder.org", "www.territorygrounder.org"
      ]
    }
  }
}

resource "kubernetes_manifest" "wildcard_cert_territorygrounder_com" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.letsencrypt_prod]
  manifest = {
    apiVersion = "cert-manager.io/v1"
    kind       = "Certificate"
    metadata = {
      name      = "wildcard-territorygrounder-com"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
    }
    spec = {
      secretName = "wildcard-territorygrounder-com-tls"
      # New key at every issuance: cert-manager 1.17 defaults to Never, which re-signs the old key.
      privateKey = {
        algorithm      = "ECDSA"
        size           = 384
        rotationPolicy = "Always"
      }
      issuerRef = {
        name = "letsencrypt-prod"
        kind = "ClusterIssuer"
      }
      dnsNames = [
        "*.territorygrounder.com",
        "territorygrounder.com"
      ]
    }
  }
}

# Wildcard Certificate - groundnet.net
resource "kubernetes_manifest" "wildcard_cert_groundnet_net" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.letsencrypt_prod]
  manifest = {
    apiVersion = "cert-manager.io/v1"
    kind       = "Certificate"
    metadata = {
      name      = "wildcard-groundnet-net"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
    }
    spec = {
      secretName = "wildcard-groundnet-net-tls"
      # New key at every issuance: cert-manager 1.17 defaults to Never, which re-signs the old key.
      privateKey = {
        algorithm      = "ECDSA"
        size           = 384
        rotationPolicy = "Always"
      }
      issuerRef = {
        name = "letsencrypt-prod"
        kind = "ClusterIssuer"
      }
      dnsNames = [
        "*.groundnet.net",
        "groundnet.net"
      ]
    }
  }
}

# Wildcard Certificate - zafeiridis.com (george.zafeiridis.com portfolio)
resource "kubernetes_manifest" "wildcard_cert_zafeiridis_com" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.letsencrypt_prod]
  manifest = {
    apiVersion = "cert-manager.io/v1"
    kind       = "Certificate"
    metadata = {
      name      = "wildcard-zafeiridis-com"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
    }
    spec = {
      secretName = "wildcard-zafeiridis-com-tls"
      # New key at every issuance: cert-manager 1.17 defaults to Never, which re-signs the old key.
      privateKey = {
        algorithm      = "ECDSA"
        size           = 384
        rotationPolicy = "Always"
      }
      issuerRef = {
        name = "letsencrypt-prod"
        kind = "ClusterIssuer"
      }
      dnsNames = [
        "*.zafeiridis.com",
        "zafeiridis.com"
      ]
    }
  }
}

# Wildcard Certificate - safertogether.eu (MeshSat Treffpunkt campaign site,
# MESHSAT-1793, 4 Nov 2026). Served from the EU VPS edges only (CH + NO):
# txhou01vps01 refuses the SNI before TLS, so its HAProxy never loads this pem.
resource "kubernetes_manifest" "wildcard_cert_safertogether_eu" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.letsencrypt_prod]
  manifest = {
    apiVersion = "cert-manager.io/v1"
    kind       = "Certificate"
    metadata = {
      name      = "wildcard-safertogether-eu"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
    }
    spec = {
      secretName = "wildcard-safertogether-eu-tls"
      # New key at every issuance: these keys sat on the US edge (IFRNLLEI01PRD-2242).
      privateKey = {
        algorithm      = "ECDSA"
        size           = 384
        rotationPolicy = "Always"
      }
      issuerRef = {
        name = "letsencrypt-prod"
        kind = "ClusterIssuer"
      }
      dnsNames = [
        "*.safertogether.eu",
        "safertogether.eu"
      ]
    }
  }
}

# Certificate for the US edge only - the meshsat.net names it still serves
# (MESHSAT-1948, 1 Dec 2026). txhou01vps01 refuses hub, auth, twenty and bridge
# before TLS, but it held the *.meshsat.net wildcard key, which is valid for
# those names too. This certificate lists ONLY the public names that edge
# terminates, with a key of its own, so the wildcard no longer has to be there:
# AWX keeps meshsat.net.pem off the non-EU edge (eu_only_cert_patterns) and its
# HAProxy loads meshsat.net.us.edge.pem instead. mqtt-hub and reticulum are TLS
# passthrough there and need no certificate. A name added here must NOT be an
# EU-only one; a name that becomes EU-only is removed here.
resource "kubernetes_manifest" "cert_meshsat_net_us_edge" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.letsencrypt_prod]
  manifest = {
    apiVersion = "cert-manager.io/v1"
    kind       = "Certificate"
    metadata = {
      name      = "meshsat-net-us-edge"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
    }
    spec = {
      secretName = "meshsat-net-us-edge-tls"
      privateKey = {
        algorithm      = "ECDSA"
        size           = 384
        rotationPolicy = "Always"
      }
      issuerRef = {
        name = "letsencrypt-prod"
        kind = "ClusterIssuer"
      }
      dnsNames = [
        "meshsat.net",
        "www.meshsat.net",
        "docs.meshsat.net",
        "get.meshsat.net",
        "status.meshsat.net",
        "shop.meshsat.net",
        "order.meshsat.net",
        "list.meshsat.net"
      ]
    }
  }
}

# Wildcard Certificate - ellizg.com (portfolio.ellizg.com + card.ellizg.com)
#
# ADOPTED, not created: this Certificate has existed in the cluster since
# 2026-07-14, applied by hand with kubectl and declared nowhere. It renews
# (cert-manager owns it), so nothing was visibly broken, but no rebuild or DR
# restore would have recreated it. Commit 874cdcb9 named this exact gap in
# August while closing it for zafeiridis. k8s/imports.tf adopts the live object
# so the plan reads "1 to import, 0 to add"; delete that file once spent.
resource "kubernetes_manifest" "wildcard_cert_ellizg_com" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.letsencrypt_prod]
  manifest = {
    apiVersion = "cert-manager.io/v1"
    kind       = "Certificate"
    metadata = {
      name      = "wildcard-ellizg-com"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
    }
    spec = {
      secretName = "wildcard-ellizg-com-tls"
      # New key at every issuance: cert-manager 1.17 defaults to Never, which re-signs the old key.
      privateKey = {
        algorithm      = "ECDSA"
        size           = 384
        rotationPolicy = "Always"
      }
      issuerRef = {
        name = "letsencrypt-prod"
        kind = "ClusterIssuer"
      }
      dnsNames = [
        "*.ellizg.com",
        "ellizg.com"
      ]
    }
  }
}

# =============================================================================
# ExternalSecret - consume wildcard cert from OpenBao — CONSUMER role only
# =============================================================================
# The issuer cluster's PushSecret (above) publishes the renewed wildcard
# cert+key to OpenBao; the consumer cluster materialises it here as a
# kubernetes.io/tls secret under the same name the issuer cluster uses, so
# every downstream reference (ingress default cert, AWX cert sync, ...) is
# site-agnostic. deletionPolicy Retain: the cert must survive ESO restarts.
# =============================================================================
resource "kubernetes_manifest" "wildcard_external_secret" {
  count = var.acme_issuer_enabled ? 0 : 1
  manifest = {
    apiVersion = "external-secrets.io/v1"
    kind       = "ExternalSecret"
    metadata = {
      name      = "wildcard-cert"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
    }
    spec = {
      refreshInterval = "1h"
      secretStoreRef = {
        kind = "ClusterSecretStore"
        name = "openbao"
      }
      target = {
        name = "wildcard-nuclearlighters-net-tls"
        template = {
          type = "kubernetes.io/tls"
          data = {
            "tls.crt" = "{{ .tlscrt }}"
            "tls.key" = "{{ .tlskey }}"
          }
        }
        deletionPolicy = "Retain"
      }
      data = [
        {
          secretKey = "tlscrt"
          remoteRef = {
            key      = var.wildcard_cert_path
            property = "tls.crt"
          }
        },
        {
          secretKey = "tlskey"
          remoteRef = {
            key      = var.wildcard_cert_path
            property = "tls.key"
          }
        }
      ]
    }
  }

  depends_on = [helm_release.cert_manager]
}

# =============================================================================
# PushSecret: *.meshsat.net wildcard -> OpenBao (MESHSAT-865)
# The MeshSat Hub runs on notrf01cl01k8s; its ingress, the NATS websocket TLS
# listener and the Reticulum stunnel consume *.meshsat.net through an
# ExternalSecret reading k8s/shared/wildcard-meshsat-net-tls. This closes the
# renewal loop like the omoikane wildcard (LE -> NL cert-manager -> OpenBao ->
# ESO). The AWX daily cert distribution to /srv/certs stays for the edge VPS
# and the DMZ hosts.
# =============================================================================
resource "kubernetes_manifest" "pushsecret_wildcard_meshsat_net" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.wildcard_cert_meshsat_net]

  manifest = {
    apiVersion = "external-secrets.io/v1alpha1"
    kind       = "PushSecret"
    metadata = {
      name      = "push-wildcard-meshsat-net"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
      labels = {
        "app.kubernetes.io/component"  = "cert-sync"
        "app.kubernetes.io/managed-by" = "opentofu"
      }
    }
    spec = {
      refreshInterval = "1h"
      secretStoreRefs = [
        {
          name = "openbao"
          kind = "ClusterSecretStore"
        }
      ]
      selector = {
        secret = {
          name = "wildcard-meshsat-net-tls"
        }
      }
      data = [
        {
          match = {
            secretKey = "tls.crt"
            remoteRef = {
              remoteKey = "k8s/shared/wildcard-meshsat-net-tls"
              property  = "tls.crt"
            }
          }
        },
        {
          match = {
            secretKey = "tls.key"
            remoteRef = {
              remoteKey = "k8s/shared/wildcard-meshsat-net-tls"
              property  = "tls.key"
            }
          }
        }
      ]
    }
  }
}
