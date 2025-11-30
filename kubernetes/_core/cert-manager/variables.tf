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
