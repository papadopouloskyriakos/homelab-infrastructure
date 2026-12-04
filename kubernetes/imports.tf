# =============================================================================
# Import blocks: TRANSIENT. Delete each one once it has been applied.
# =============================================================================
# NL-only and mirror-exempt (scripts/k8s-mirror-exempt.txt: imports.tf).
#
# IFRNLLEI01PRD-3024, 4 December 2026: Stage 2 (!717) removed the temporary
# Certificate REDACTED_0d82b4df-p384-preflight, but cert-manager does
# not delete a Certificate's Secret (no owner reference), so its Secret stayed.
# AWX template 35 copies every kubernetes.io/tls Secret of this namespace to the
# 7 edge hosts daily, and nothing serves it (it expires 3 March 2027 and never
# renews). Nothing references it (no Ingress, pod volume, ExternalSecret or
# PushSecret; checked 4 December 2026).
#
# Two MRs, the GitOps way to delete an object OpenTofu never created:
#   1. this file adopts the live Secret: plan "1 to import, 0 to add/change/destroy";
#   2. a follow-up deletes this file: plan "1 to destroy".
# ignore_changes keeps the import from planning an update. The import copies the
# Secret's data into state (as for the 4 Secrets already managed here); the same
# key already sits on the 7 edge hosts until they are cleaned.
import {
  to = kubernetes_secret_v1.orphan_wildcard_preflight_tls
  id = "cert-manager/REDACTED_0d82b4df-p384-preflight-tls"
}

resource "kubernetes_secret_v1" "orphan_wildcard_preflight_tls" {
  metadata {
    name      = "REDACTED_0d82b4df-p384-preflight-tls"
    namespace = "cert-manager"
  }
  type = "kubernetes.io/tls"

  lifecycle {
    ignore_changes = [data, binary_data, metadata[0].annotations, metadata[0].labels]
  }
}
