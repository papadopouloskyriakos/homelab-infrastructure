# =============================================================================
# cert-manager
# =============================================================================
resource "kubernetes_namespace" "cert_manager" {
  metadata {
    name = "cert-manager"
    labels = {
      "app.kubernetes.io/managed-by" = "opentofu"
    }
  }
}
resource "helm_release" "cert_manager" {
  name       = "cert-manager"
  namespace  = kubernetes_namespace.cert_manager.metadata[0].name
  repository = "https://charts.jetstack.io"
  chart      = "cert-manager"
  version    = var.chart_version
  values = [yamlencode({
    installCRDs                   = false
    dns01RecursiveNameservers     = "1.1.1.1:53,1.0.0.1:53"
    dns01RecursiveNameserversOnly = true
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
  })]
}
# =============================================================================
# Cloudflare API Token (via External Secrets)
# =============================================================================
resource "kubernetes_manifest" "cloudflare_external_secret" {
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
# ClusterIssuer - Let's Encrypt Production
# =============================================================================
resource "kubernetes_manifest" "letsencrypt_prod" {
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
# RBAC for AWX to read TLS secrets
# =============================================================================
resource "kubernetes_role" "awx_cert_reader" {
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
  metadata {
    name      = "awx-cert-reader"
    namespace = kubernetes_namespace.cert_manager.metadata[0].name
  }

  role_ref {
    api_group = "rbac.authorization.k8s.io"
    kind      = "Role"
    name      = kubernetes_role.awx_cert_reader.metadata[0].name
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

resource "kubernetes_manifest" "cert_territorygrounder_aliases" {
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
