# =============================================================================
# Kubernetes Infrastructure - Main Entry Point
# =============================================================================

locals {
  common_labels = {
    "managed-by"  = "opentofu"
    "environment" = "production"
    "repository"  = "infrastructure-nl-production"
  }
  
  # Timezone for all workloads
  timezone = "Europe/Amsterdam"
}
