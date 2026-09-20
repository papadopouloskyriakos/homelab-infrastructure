variable "internal_ca_enabled" {
  description = "Create the self-signed internal CA (selfsigned-bootstrap -> meshsat-internal-ca) for cluster-internal TLS. Enable only where a consumer exists: today that is the meshsat-hub NATS route port on notrf01, whose members authenticate with a shared credential but still speak plaintext to each other (MESHSAT-1194). NL and GR have no meshsat-hub namespace and no NATS pods, so enabling it there would create a 10-year CA and two ClusterIssuers that nothing uses."
  type        = bool
  default     = false
}

variable "chart_version" {
  description = "cert-manager Helm chart version"
  type        = string
  default     = "1.17.1"
}

variable "service_monitor_enabled" {
  description = "Enable Prometheus ServiceMonitor"
  type        = bool
  default     = true
}

variable "acme_email" {
  description = "Email for Let's Encrypt notifications"
  type        = string
  default     = "viqufzhj@mail.example.net"
}

variable "acme_issuer_enabled" {
  description = "Role gate. true (NL): run the ACME issuer stack — ClusterIssuer, Cloudflare ExternalSecret, all Certificates, PushSecret to OpenBao, AWX RBAC. false (GR): consume the wildcard cert from OpenBao via ExternalSecret instead."
  type        = bool
  default     = true
}

variable "install_crds" {
  description = <<-EOT
    Whether the Helm release renders/owns the cert-manager CRDs (crds.enabled).
    ASYMMETRIC-BY-HISTORY — do NOT align the two sites:
      NL = false: CRDs were installed out-of-band at bootstrap and are NOT
                  helm-owned; enabling would make helm try to adopt/own them.
      GR = true:  the release was installed with crds.enabled=true, so the
                  CRDs are helm-owned there; disabling would drop them from
                  the rendered manifest set on the next upgrade (deletion is
                  only prevented by crds.keep=true, pinned in main.tf).
  EOT
  type        = bool
  default     = false
}

variable "wildcard_cert_path" {
  description = "Path to wildcard certificate in OpenBao (consumer role: ExternalSecret remoteRef.key). The issuer-side PushSecret writes the ESO-relative form k8s/shared/wildcard-tls of this same path."
  type        = string
  default     = "secret/k8s/shared/wildcard-tls"
}
