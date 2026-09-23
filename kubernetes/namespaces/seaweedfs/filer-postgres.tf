# =============================================================================
# SeaweedFS filer metadata store — shared CNPG Postgres (IFRNLLEI01PRD-2605)
#
# Why: per-filer leveldb2 stores are the root enabler of the 2026 object-
# corruption class (IFRNLLEI01PRD-2090 signatures). Two filers with private
# embedded stores, reconciled by the async meta-aggregator, can commit
# inconsistent chunk lists under stalled-PUT client retries; leveldb has no
# crash story (gr filer leveldb damage, 2026-08-16). One shared postgres2
# store makes both filers stateless readers of a single transactional truth —
# the upstream-supported multi-filer pattern.
#
# Sequencing: enable filer_meta_db_enabled and verify this cluster healthy
# BEFORE flipping filer_store = "postgres2" (values.yaml.tpl). The CNPG CRDs
# must already exist (cnpg_enabled) or kubernetes_manifest fails at PLAN time
# (greenfield lesson, IFRNLLEI01PRD-2403).
#
# Replication is 2-instance ASYNC (no minSyncReplicas): with only one replica,
# synchronous commit would block ALL S3 metadata writes whenever the replica
# is down — an availability trade this store cannot afford. Failover RPO is
# milliseconds, strictly better than the leveldb crash story it replaces.
#
# Backup: barman base+WAL to the OTHER site's S3 — never into the S3 this DB
# serves (a filer-meta restore must not depend on the filer being up).
# =============================================================================

resource "kubernetes_manifest" "filer_meta_cluster" {
  count = var.filer_meta_db_enabled ? 1 : 0

  manifest = {
    apiVersion = "postgresql.cnpg.io/v1"
    kind       = "Cluster"
    metadata = {
      name      = "seaweedfs-filer-meta"
      namespace = kubernetes_namespace_v1.seaweedfs.metadata[0].name
      labels = {
        "app.kubernetes.io/name"       = "seaweedfs"
        "app.kubernetes.io/component"  = "filer-meta"
        "app.kubernetes.io/managed-by" = "opentofu"
        "environment"                  = "production"
      }
    }
    spec = merge(
      {
        instances             = 2
        primaryUpdateStrategy = "unsupervised"
        # PodMonitor so the CNPG exporter is scraped (IFRNLLEI01PRD-2831): until
        # 2026-09-10 NO CNPG cluster in the estate exported metrics, so a stuck
        # ScheduledBackup (omoikane-main, 17 days, WAL retention never pruning)
        # was invisible. seaweedfs-capacity-alerts.tf keys on these series.
        monitoring = {
          enablePodMonitor = true
        }
        bootstrap = {
          initdb = {
            database = "seaweedfs_filer"
            owner    = "filer"
          }
        }
        storage = {
          size         = "10Gi"
          storageClass = var.storage_class_retain
        }
        resources = {
          requests = {
            cpu    = "50m"
            memory = "256Mi"
          }
          limits = {
            memory = "1Gi"
          }
        }
        # tolerations are added only where the PVs are node-pinned; see
        # var.tolerate_disk_pressure for the deadlock it breaks.
        affinity = merge({
          enablePodAntiAffinity = true
          topologyKey           = "kubernetes.io/hostname"
          }, var.tolerate_disk_pressure ? {
          tolerations = [
            {
              key      = "node.kubernetes.io/disk-pressure"
              operator = "Exists"
              effect   = "NoSchedule"
            }
          ]
        } : {})
      },
      var.filer_meta_backup_endpoint != "" ? {
        backup = {
          barmanObjectStore = {
            destinationPath = "s3://${var.filer_meta_backup_bucket}"
            endpointURL     = var.filer_meta_backup_endpoint
            s3Credentials = {
              accessKeyId = {
                name = "seaweedfs-filer-meta-backup-s3"
                key  = "ACCESS_KEY_ID"
              }
              secretAccessKey = {
                name = "seaweedfs-filer-meta-backup-s3"
                key  = "ACCESS_SECRET_KEY"
              }
            }
            wal = {
              compression = "gzip"
            }
          }
          retentionPolicy = "14d"
        }
      } : {}
    )
  }

  depends_on = [kubernetes_namespace_v1.seaweedfs]
}

# Nightly base backup at 01:30 UTC — before the 02:00 velero window, so the
# cross-site WAN transfer does not stack on the backup pile-up.
resource "kubernetes_manifest" "filer_meta_scheduled_backup" {
  count = var.filer_meta_db_enabled && var.filer_meta_backup_endpoint != "" ? 1 : 0

  manifest = {
    apiVersion = "postgresql.cnpg.io/v1"
    kind       = "ScheduledBackup"
    metadata = {
      name      = "seaweedfs-filer-meta-daily"
      namespace = kubernetes_namespace_v1.seaweedfs.metadata[0].name
      labels = {
        "app.kubernetes.io/name"       = "seaweedfs"
        "app.kubernetes.io/component"  = "filer-meta"
        "app.kubernetes.io/managed-by" = "opentofu"
        "environment"                  = "production"
      }
    }
    spec = {
      schedule             = "0 30 1 * * *"
      backupOwnerReference = "self"
      cluster = {
        name = "seaweedfs-filer-meta"
      }
    }
  }

  depends_on = [kubernetes_manifest.filer_meta_cluster]
}

# Cross-site S3 credentials for barman (OpenBao k8s/seaweedfs/filer-meta-backup-s3;
# the identity itself belongs in the TARGET site's canonical s3-credentials JSON —
# never live-only, per the 2026-08-19 vanished-barman-identity lesson).
resource "kubernetes_manifest" "filer_meta_backup_externalsecret" {
  count = var.filer_meta_db_enabled && var.filer_meta_backup_endpoint != "" ? 1 : 0

  manifest = {
    apiVersion = "external-secrets.io/v1"
    kind       = "ExternalSecret"
    metadata = {
      name      = "seaweedfs-filer-meta-backup-s3"
      namespace = kubernetes_namespace_v1.seaweedfs.metadata[0].name
      labels = {
        "app.kubernetes.io/name"       = "seaweedfs"
        "app.kubernetes.io/component"  = "filer-meta"
        "app.kubernetes.io/managed-by" = "opentofu"
        "environment"                  = "production"
      }
    }
    spec = {
      refreshInterval = "1h"
      secretStoreRef = {
        name = "openbao"
        kind = "ClusterSecretStore"
      }
      target = {
        name           = "seaweedfs-filer-meta-backup-s3"
        creationPolicy = "Owner"
        deletionPolicy = "Retain"
      }
      data = [
        {
          secretKey = "ACCESS_KEY_ID"
          remoteRef = {
            key      = "k8s/backup-gateway/auth" # gateway LOCAL key pair since 2026-09-23 (IFRNLLEI01PRD-2850)
            property = "access_key"
          }
        },
        {
          secretKey = "ACCESS_SECRET_KEY"
          remoteRef = {
            key      = "k8s/backup-gateway/auth" # gateway LOCAL key pair since 2026-09-23 (IFRNLLEI01PRD-2850)
            property = "secret_key"
          }
        }
      ]
    }
  }

  depends_on = [kubernetes_namespace_v1.seaweedfs]
}
