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
          enabled   = var.REDACTED_46d876c8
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
resource "kubernetes_manifest" "REDACTED_cad964aa" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_namespace.cert_manager]
  manifest = {
    apiVersion = "external-secrets.io/v1"
    kind       = "ExternalSecret"
    metadata = {
      name      = "REDACTED_fb8d60db"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
    }
    spec = {
      refreshInterval = "1h"
      secretStoreRef = {
        kind = "ClusterSecretStore"
        name = "openbao"
      }
      target = {
        name = "REDACTED_fb8d60db"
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
          name = "REDACTED_47c187d7"
        }
        solvers = [
          {
            dns01 = {
              cloudflare = {
                apiTokenSecretRef = {
                  name = "REDACTED_fb8d60db"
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
      name      = "REDACTED_0d82b4df"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
    }
    spec = {
      secretName = "REDACTED_0d82b4df-tls"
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

# TEMPORARY (IFRNLLEI01PRD-3024): the same names as REDACTED_0d82b4df with an ECDSA
# P-384 key, for the Proxmox / Synology / Pi-hole pre-flight before the shared wildcard changes
# key type. Nothing consumes it unless pointed at it by hand. Removed in Stage 2.
resource "kubernetes_manifest" "wildcard_cert_p384_preflight" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.letsencrypt_prod]
  manifest = {
    apiVersion = "cert-manager.io/v1"
    kind       = "Certificate"
    metadata = {
      name      = "REDACTED_0d82b4df-p384-preflight"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
    }
    spec = {
      secretName = "REDACTED_0d82b4df-p384-preflight-tls"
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
resource "kubernetes_manifest" "REDACTED_501d268e" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.letsencrypt_prod]
  manifest = {
    apiVersion = "cert-manager.io/v1"
    kind       = "Certificate"
    metadata = {
      name      = "REDACTED_e5e9325b"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
    }
    spec = {
      secretName = "REDACTED_e5e9325b-tls"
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
resource "kubernetes_manifest" "REDACTED_c7e1769b" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.letsencrypt_prod]
  manifest = {
    apiVersion = "cert-manager.io/v1"
    kind       = "Certificate"
    metadata = {
      name      = "REDACTED_e8f1187c"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
    }
    spec = {
      secretName = "REDACTED_e8f1187c-tls"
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
resource "kubernetes_manifest" "REDACTED_52b9873f" {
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
      secretName = "REDACTED_e905fc27"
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
resource "kubernetes_manifest" "REDACTED_b497be54" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.letsencrypt_prod]
  manifest = {
    apiVersion = "cert-manager.io/v1"
    kind       = "Certificate"
    metadata = {
      name      = "REDACTED_6b2b1d03"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
    }
    spec = {
      secretName = "REDACTED_6b2b1d03-tls"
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
resource "kubernetes_manifest" "REDACTED_8e7851d8" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.letsencrypt_prod]
  manifest = {
    apiVersion = "cert-manager.io/v1"
    kind       = "Certificate"
    metadata = {
      name      = "REDACTED_f751a1db"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
    }
    spec = {
      secretName = "REDACTED_f751a1db-tls"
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
resource "kubernetes_manifest" "REDACTED_cbe107a9" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.letsencrypt_prod]
  manifest = {
    apiVersion = "cert-manager.io/v1"
    kind       = "Certificate"
    metadata = {
      name      = "REDACTED_b48b36cd"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
    }
    spec = {
      secretName = "REDACTED_b48b36cd-tls"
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
resource "kubernetes_manifest" "REDACTED_62f27f39" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.letsencrypt_prod]
  manifest = {
    apiVersion = "cert-manager.io/v1"
    kind       = "Certificate"
    metadata = {
      name      = "REDACTED_3afb42ed"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
    }
    spec = {
      secretName = "REDACTED_3afb42ed-tls"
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
resource "kubernetes_manifest" "REDACTED_a6df7556" {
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
      secretName = "REDACTED_7f4f46e4"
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
resource "kubernetes_manifest" "REDACTED_56d1f068" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.letsencrypt_prod]
  manifest = {
    apiVersion = "cert-manager.io/v1"
    kind       = "Certificate"
    metadata = {
      name      = "REDACTED_b2fe5f0b"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
    }
    spec = {
      secretName = "REDACTED_b2fe5f0b-tls"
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
resource "kubernetes_manifest" "REDACTED_af7e0fe5" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.letsencrypt_prod]
  manifest = {
    apiVersion = "cert-manager.io/v1"
    kind       = "Certificate"
    metadata = {
      name      = "REDACTED_eb368cbd"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
    }
    spec = {
      secretName = "REDACTED_eb368cbd-tls"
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
resource "kubernetes_manifest" "REDACTED_93434549" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.letsencrypt_prod]
  manifest = {
    apiVersion = "cert-manager.io/v1"
    kind       = "Certificate"
    metadata = {
      name      = "REDACTED_21a6c4fc"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
    }
    spec = {
      secretName = "REDACTED_21a6c4fc-tls"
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
resource "kubernetes_manifest" "REDACTED_5e8d96e9" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.letsencrypt_prod]
  manifest = {
    apiVersion = "cert-manager.io/v1"
    kind       = "Certificate"
    metadata = {
      name      = "REDACTED_b4121ee5"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
    }
    spec = {
      secretName = "REDACTED_b4121ee5-tls"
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
resource "kubernetes_manifest" "REDACTED_79a1dc6b" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.letsencrypt_prod]
  manifest = {
    apiVersion = "cert-manager.io/v1"
    kind       = "Certificate"
    metadata = {
      name      = "REDACTED_d39fbd43"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
    }
    spec = {
      secretName = "REDACTED_d39fbd43-tls"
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
resource "kubernetes_manifest" "REDACTED_b082092e" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.letsencrypt_prod]
  manifest = {
    apiVersion = "cert-manager.io/v1"
    kind       = "Certificate"
    metadata = {
      name      = "REDACTED_983d7ee1"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
    }
    spec = {
      secretName = "REDACTED_983d7ee1-tls"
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

resource "REDACTED_80c0cfc6" "awx_cert_reader" {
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
# OpenBao path: REDACTED_2812d784 -> *.example.net
#
# Prerequisites:
#   - OpenBao policy "external-secrets" must have create/update on
#     secret/data/k8s/shared/*
# =============================================================================

resource "kubernetes_manifest" "REDACTED_13c92cba" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.wildcard_cert]

  manifest = {
    apiVersion = "external-secrets.io/v1alpha1"
    kind       = "PushSecret"
    metadata = {
      name      = "REDACTED_d5bc0c60"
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
          name = "REDACTED_0d82b4df-tls"
        }
      }
      data = [
        {
          match = {
            secretKey = "tls.crt"
            remoteRef = {
              remoteKey = "REDACTED_b018f6b2"
              property  = "tls.crt"
            }
          }
        },
        {
          match = {
            secretKey = "tls.key"
            remoteRef = {
              remoteKey = "REDACTED_b018f6b2"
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
# reading REDACTED_a359c22f. This PushSecret closes the
# renewal loop: NL cert-manager renews -> OpenBao -> notrf01 ESO -> ingress.
# (The AWX daily cert distribution still feeds the edge VPS HAProxy files.)
resource "kubernetes_manifest" "REDACTED_2663285d" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.wildcard_cert]

  manifest = {
    apiVersion = "external-secrets.io/v1alpha1"
    kind       = "PushSecret"
    metadata = {
      name      = "REDACTED_207ca5bf"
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
          name = "REDACTED_eb368cbd-tls"
        }
      }
      data = [
        {
          match = {
            secretKey = "tls.crt"
            remoteRef = {
              remoteKey = "REDACTED_a359c22f"
              property  = "tls.crt"
            }
          }
        },
        {
          match = {
            secretKey = "tls.key"
            remoteRef = {
              remoteKey = "REDACTED_a359c22f"
              property  = "tls.key"
            }
          }
        }
      ]
    }
  }
}

resource "kubernetes_manifest" "REDACTED_8ca647ff" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.letsencrypt_prod]
  manifest = {
    apiVersion = "cert-manager.io/v1"
    kind       = "Certificate"
    metadata = {
      name      = "REDACTED_b21912a4"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
    }
    spec = {
      secretName = "REDACTED_b21912a4-tls"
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

resource "kubernetes_manifest" "REDACTED_233e2f0b" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.letsencrypt_prod]
  manifest = {
    apiVersion = "cert-manager.io/v1"
    kind       = "Certificate"
    metadata = {
      name      = "REDACTED_7dede78a"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
    }
    spec = {
      secretName = "REDACTED_7dede78a-tls"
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
resource "kubernetes_manifest" "REDACTED_7a64a702" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.letsencrypt_prod]
  manifest = {
    apiVersion = "cert-manager.io/v1"
    kind       = "Certificate"
    metadata = {
      name      = "REDACTED_9774d43a"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
    }
    spec = {
      secretName = "REDACTED_9774d43a-tls"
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
resource "kubernetes_manifest" "REDACTED_b6fbec6d" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.letsencrypt_prod]
  manifest = {
    apiVersion = "cert-manager.io/v1"
    kind       = "Certificate"
    metadata = {
      name      = "REDACTED_04774445"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
    }
    spec = {
      secretName = "REDACTED_04774445-tls"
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
resource "kubernetes_manifest" "REDACTED_8cc8d62a" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.letsencrypt_prod]
  manifest = {
    apiVersion = "cert-manager.io/v1"
    kind       = "Certificate"
    metadata = {
      name      = "REDACTED_0b56fffb"
      namespace = kubernetes_namespace.cert_manager.metadata[0].name
    }
    spec = {
      secretName = "REDACTED_0b56fffb-tls"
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
resource "kubernetes_manifest" "REDACTED_1c3fab10" {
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
      secretName = "REDACTED_cd95cdbc"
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
resource "kubernetes_manifest" "REDACTED_c665cfe3" {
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
        name = "REDACTED_0d82b4df-tls"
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
# ExternalSecret reading REDACTED_6b21d4ca. This closes the
# renewal loop like the omoikane wildcard (LE -> NL cert-manager -> OpenBao ->
# ESO). The AWX daily cert distribution to /srv/certs stays for the edge VPS
# and the DMZ hosts.
# =============================================================================
resource "kubernetes_manifest" "REDACTED_91d3fb5a" {
  count      = var.acme_issuer_enabled ? 1 : 0
  depends_on = [kubernetes_manifest.REDACTED_b497be54]

  manifest = {
    apiVersion = "external-secrets.io/v1alpha1"
    kind       = "PushSecret"
    metadata = {
      name      = "REDACTED_d86e428b"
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
          name = "REDACTED_6b2b1d03-tls"
        }
      }
      data = [
        {
          match = {
            secretKey = "tls.crt"
            remoteRef = {
              remoteKey = "REDACTED_6b21d4ca"
              property  = "tls.crt"
            }
          }
        },
        {
          match = {
            secretKey = "tls.key"
            remoteRef = {
              remoteKey = "REDACTED_6b21d4ca"
              property  = "tls.key"
            }
          }
        }
      ]
    }
  }
}
