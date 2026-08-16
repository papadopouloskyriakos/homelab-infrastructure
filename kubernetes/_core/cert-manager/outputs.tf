output "namespace" {
  description = "cert-manager namespace"
  value       = kubernetes_namespace.cert_manager.metadata[0].name
}

output "wildcard_secret_name" {
  description = "Name of the wildcard TLS secret (same on both roles: issued by cert-manager on the issuer cluster, materialised from OpenBao on the consumer cluster)"
  value       = "wildcard-nuclearlighters-net-tls"
}
