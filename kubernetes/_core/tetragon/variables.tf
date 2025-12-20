# ========================================================================
# Tetragon Module Variables
# ========================================================================

# ========================================================================
# Core Settings
# ========================================================================

variable "tetragon_version" {
  description = "Tetragon Helm chart version"
  type        = string
  default     = "1.6.0"
}

variable "cluster_name" {
  description = "Kubernetes cluster name for event correlation"
  type        = string
  default     = "nlcl01k8s"
}

# ========================================================================
# Resource Limits
# ========================================================================

variable "tetragon_cpu_request" {
  description = "CPU request for Tetragon agent pods"
  type        = string
  default     = "100m"
}

variable "tetragon_memory_request" {
  description = "Memory request for Tetragon agent pods"
  type        = string
  default     = "128Mi"
}

variable "tetragon_cpu_limit" {
  description = "CPU limit for Tetragon agent pods"
  type        = string
  default     = "1"
}

variable "tetragon_memory_limit" {
  description = "Memory limit for Tetragon agent pods"
  type        = string
  default     = "512Mi"
}

# ========================================================================
# TracingPolicy Toggles
# ========================================================================
# All policies are observe-only (no enforcement)
# Enable/disable based on noise tolerance and use case
# ========================================================================

variable "enable_process_exec_policy" {
  description = "Enable process execution monitoring policy"
  type        = bool
  default     = true
}

variable "enable_sensitive_files_policy" {
  description = "Enable sensitive file access monitoring policy"
  type        = bool
  default     = true
}

variable "enable_privilege_escalation_policy" {
  description = "Enable privilege escalation monitoring policy"
  type        = bool
  default     = true
}

variable "enable_kubectl_exec_policy" {
  description = "Enable kubectl exec monitoring policy"
  type        = bool
  default     = true
}

variable "enable_network_monitor_policy" {
  description = "Enable network connection monitoring policy (can be noisy)"
  type        = bool
  default     = false
}

# ========================================================================
# Export Configuration
# ========================================================================

variable "export_rate_limit" {
  description = "Rate limit for exports in events per second (-1 for unlimited)"
  type        = number
  default     = 1000
}

# ========================================================================
# Grafana Dashboard
# ========================================================================

variable "enable_grafana_dashboard" {
  description = "Deploy Tetragon Grafana dashboard ConfigMap"
  type        = bool
  default     = true
}

variable "grafana_dashboard_namespace" {
  description = "Namespace where Grafana is deployed"
  type        = string
  default     = "monitoring"
}

variable "grafana_sidecar_label" {
  description = "Label that Grafana sidecar watches for dashboard ConfigMaps"
  type        = string
  default     = "grafana_dashboard"
}
# ========================================================================
# Monitoring
# ========================================================================

variable "service_monitor_enabled" {
  description = "Enable Prometheus ServiceMonitor"
  type        = bool
  default     = true
}
