# =============================================================================
# Variables for Ingress NGINX Controller
# =============================================================================

variable "default_ssl_certificate" {
  description = "Default SSL certificate for ingress (namespace/secret-name)"
  type        = string
  default     = "cert-manager/wildcard-nuclearlighters-net-tls"
}
