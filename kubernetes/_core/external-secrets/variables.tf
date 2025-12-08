variable "chart_version" {
  description = "External Secrets Operator Helm chart version"
  type        = string
  default     = "0.12.1"
}

variable "service_monitor_enabled" {
  description = "Enable Prometheus ServiceMonitor"
  type        = bool
  default     = true
}

variable "openbao_address" {
  description = "OpenBao server address"
  type        = string
  default     = "https://openbao.example.net:8200"
}

variable "openbao_role" {
  description = "OpenBao Kubernetes auth role"
  type        = string
  default     = "external-secrets"
}

variable "openbao_ca_cert" {
  description = "OpenBao CA certificate (base64 encoded)"
  type        = string
}
