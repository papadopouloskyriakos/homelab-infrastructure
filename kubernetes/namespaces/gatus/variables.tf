# =============================================================================
# Variables for Gatus Module
# =============================================================================
# Canonical NL<->GR mirror module (2026-08-16 campaign). Defaults are the NL
# values; the GR root call overrides every site-specific input. Do NOT
# hardcode a site-specific value in main.tf — parameterize it here.
# =============================================================================

# -----------------------------------------------------------------------------
# Site Configuration
# -----------------------------------------------------------------------------
variable "site_code" {
  description = "Short site identifier (nl or gr). Reserved for site labeling; not currently referenced by resources — kept per mirror-campaign variable surface."
  type        = string
  default     = "nl"
}

variable "site_name" {
  description = "Human-readable site name shown in the status-page UI description"
  type        = string
  default     = "Netherlands"
}

variable "timezone" {
  description = "Timezone for Gatus container"
  type        = string
  default     = "Europe/Amsterdam"
}

# -----------------------------------------------------------------------------
# Gatus Version & Image
# -----------------------------------------------------------------------------
variable "gatus_version" {
  description = "Gatus container image version"
  type        = string
  default     = "v5.36.0" # mirror-campaign contract exception: adopt v5.36.0 on both sites
}

# -----------------------------------------------------------------------------
# UI Configuration
# -----------------------------------------------------------------------------
variable "gatus_ui_title" {
  description = "Title shown on status page"
  type        = string
  default     = "Nuclear Lighters Status"
}

variable "gatus_ui_header" {
  description = "Header text on status page"
  type        = string
  default     = "Nuclear Lighters"
}

variable "gatus_ui_link" {
  description = "Link for logo/header click"
  type        = string
  default     = "https://kyriakos.papadopoulos.tech"
}

# -----------------------------------------------------------------------------
# Hostname Configuration
# -----------------------------------------------------------------------------
variable "gatus_hostname" {
  description = "Hostname for Gatus ingress (NL: nl-gatus.*, GR: gr-gatus.*)"
  type        = string
  default     = "nl-gatus.example.net"
}

# -----------------------------------------------------------------------------
# Prometheus Configuration (for network checks)
# -----------------------------------------------------------------------------
variable "prometheus_hostname" {
  description = "Prometheus hostname for API queries (NL: nl-prometheus.*, GR: gr-prometheus.*)"
  type        = string
  default     = "nl-prometheus.example.net"
}

# -----------------------------------------------------------------------------
# Network Monitoring Thresholds (site-specific — GR overrides in root call)
# -----------------------------------------------------------------------------
variable "expected_frr_bgp_sessions" {
  description = "Minimum expected FRR BGP sessions (established) as seen from this site's Prometheus"
  type        = number
  default     = 35 # NL: alert if fewer than 35 of ~39 sessions. GR root passes 12.
}

variable "prometheus_query_url" {
  description = "Base URL of this site's Prometheus API for the Prometheus-backed rows. Empty = https://<prometheus_hostname>. NO: https://no-prometheus.example.net:8443 (edge relay)."
  type        = string
  default     = ""
  validation {
    condition     = var.prometheus_query_url == "" || can(regex("^https?://[^/]+(:[0-9]+)?/?$", var.prometheus_query_url))
    error_message = "prometheus_query_url must be empty or scheme://host[:port] with no path."
  }
}

variable "expected_cilium_bgp_sessions" {
  description = "Minimum expected Cilium BGP sessions (established) as seen from this site's Prometheus. 0 = no Cilium BGP Sessions row"
  type        = number
  default     = 4 # NL: 4. GR root passes 3.
}

variable "expected_ipsec_tunnels" {
  description = "Minimum mesh IPsec legs with an installed child SA (mesh_sa_heal_child_installed, this site's own scrape). 0 = no IPsec Tunnels row."
  type        = number
  default     = 0
}

# -----------------------------------------------------------------------------
# Storage Configuration
# -----------------------------------------------------------------------------
variable "storage_class_delete" {
  description = "Delete-reclaim storage class for the Gatus PVC (ephemeral stateful data). NL: synology-csi-nl-nas01-iscsi-delete, GR: iscsi-ssd-delete."
  type        = string
  default     = "synology-csi-nl-nas01-iscsi-delete"
}

variable "gatus_storage_size" {
  description = "Storage size for Gatus SQLite database"
  type        = string
  default     = "1Gi"
}

# -----------------------------------------------------------------------------
# Resource Configuration
# -----------------------------------------------------------------------------
variable "gatus_cpu_request" {
  description = "CPU request for Gatus"
  type        = string
  default     = "10m"
}

variable "gatus_memory_request" {
  description = "Memory request for Gatus"
  type        = string
  default     = "64Mi"
}

variable "gatus_cpu_limit" {
  description = "CPU limit for Gatus"
  type        = string
  default     = "200m"
}

variable "gatus_memory_limit" {
  description = "Memory limit for Gatus"
  type        = string
  default     = "256Mi"
}

# -----------------------------------------------------------------------------
# Certificate / TLS Configuration
# -----------------------------------------------------------------------------
# NL runs cert-manager with a per-host ACME Certificate ("gatus-tls").
# GR consumes the wildcard secret synced from NL (via OpenBao PushSecret) and
# runs NO ACME issuance for this host — so the Certificate resource and the
# cert-manager Prometheus endpoint are both gated on acme_issuer_enabled.
variable "acme_issuer_enabled" {
  description = "Whether cert-manager ACME issuance is active on this cluster (NL true, GR false). Gates the gatus-tls Certificate resource and the cert-manager status endpoint."
  type        = bool
  default     = true
}

variable "cert_issuer_name" {
  description = "cert-manager issuer name (only used when acme_issuer_enabled)"
  type        = string
  default     = "letsencrypt-prod"
}

variable "cert_issuer_kind" {
  description = "cert-manager issuer kind (Issuer or ClusterIssuer)"
  type        = string
  default     = "ClusterIssuer"
}

variable "tls_secret_name" {
  description = "TLS secret name for the ingress. NL: gatus-tls (issued by the gated Certificate). GR: wildcard-nuclearlighters-net-tls."
  type        = string
  default     = "gatus-tls"
}

# -----------------------------------------------------------------------------
# Additional Endpoints (for site-specific checks)
# -----------------------------------------------------------------------------
variable "additional_endpoints" {
  description = "Additional endpoints to monitor (site-specific)"
  type = list(object({
    name       = string
    group      = string
    url        = string
    interval   = optional(string, "60s")
    conditions = list(string)
    headers    = optional(map(string), {})
    client     = optional(object({ insecure = bool }), null)
    dns        = optional(object({ query-name = string, query-type = string }), null)
  }))
  default = []
}

# -----------------------------------------------------------------------------
# Webhook Alerting Configuration
# -----------------------------------------------------------------------------
# -----------------------------------------------------------------------------
# HAProxy Edge Node Authentication
# -----------------------------------------------------------------------------
variable "haproxy_stats_auth" {
  description = "Base64 encoded HAProxy stats authentication (user:pass). MUST be supplied by the root (tfvars) — an empty value breaks the two Edge endpoint checks."
  type        = string
  default     = ""
  sensitive   = true
}

# -----------------------------------------------------------------------------
# ntfy paging (2026-08-25 cutover). Empty values disable Gatus alerting
# entirely (alerting = null) — the deliberate GR/NO state.
# -----------------------------------------------------------------------------
variable "ntfy_url" {
  description = "ntfy server URL (NL LAN: http://10.0.X.X:8880, the Matrix-stack ntfy on nl-matrix01). Empty = alerting off."
  type        = string
  default     = ""

  validation {
    condition     = var.ntfy_url == "" || can(regex("^https?://[0-9]+\\.[0-9]+\\.[0-9]+\\.[0-9]+(:[0-9]+)?(/.*)?$", var.ntfy_url))
    error_message = "ntfy_url must be empty or http(s)://<IPv4>[:port]: the Gatus egress policy opens exactly that address as a /32 (a hostname would need a toFQDNs rule)."
  }
}

variable "ntfy_topic" {
  description = "ntfy topic for alerts (alrt-tier1 — shared with the paging bridge so the phone has one subscription)."
  type        = string
  default     = ""
}

variable "ntfy_token" {
  description = "ntfy access token (user alerts-pub, write-only on alrt-*)."
  type        = string
  default     = ""
  sensitive   = true
}

variable "seaweedfs_enabled" {
  description = "Include the SeaweedFS master/S3 checks (NL + GR). false since 2026-09-25: both stores retired."
  type        = bool
  default     = true
}
