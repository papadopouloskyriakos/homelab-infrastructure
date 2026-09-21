output "cronjob_name" {
  description = "Name of the janitor CronJob (CnpgJanitorNoSuccess keys on it)"
  value       = kubernetes_manifest.cnpg_janitor_cronjob.manifest.metadata.name
}
