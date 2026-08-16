# ========================================================================
# Tetragon Module Variables
# ========================================================================

# ========================================================================
# Core Settings
# ========================================================================

variable "namespace" {
  description = "Kubernetes namespace for Tetragon"
  type        = string
  default     = "kube-system"
}

variable "tetragon_version" {
  description = "Tetragon Helm chart version"
  type        = string
  default     = "1.6.0"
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
  description = "Enable process execution monitoring policy (disabled on both sites: raw_syscalls tracepoint is high-volume)"
  type        = bool
  default     = false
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

variable "export_base_path" {
  description = "Base path for Tetragon export files"
  type        = string
  default     = "/var/log/tetragon"
}

variable "export_filename" {
  description = "Filename for Tetragon event exports"
  type        = string
  default     = "tetragon.log"
}

variable "export_file_max_size_mb" {
  description = "Maximum size of export file in MB before rotation"
  type        = number
  default     = 50
}

variable "export_file_max_backups" {
  description = "Maximum number of backup files to keep"
  type        = number
  default     = 2
}

variable "export_rate_limit" {
  description = "Rate limit for event export (-1 for unlimited)"
  type        = number
  default     = 1000
}

# ========================================================================
# Monitoring
# ========================================================================

variable "service_monitor_enabled" {
  description = "Enable Prometheus ServiceMonitor"
  type        = bool
  default     = true
}
