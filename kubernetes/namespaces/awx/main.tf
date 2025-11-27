# =============================================================================
# AWX (Ansible Automation Platform)
# =============================================================================
# Deployed via AWX Operator
# This file manages: Namespace, StorageClass, PVs, PVC, AWX CR
#
# Import commands (run before first apply):
# tofu import 'module.awx.kubernetes_namespace.awx' 'awx'
# tofu import 'module.awx.kubernetes_storage_class.nfs_sc' 'nfs-sc'
# tofu import 'module.awx.kubernetes_persistent_volume.awx_postgres' 'awx-postgres-data-pv'
# tofu import 'module.awx.kubernetes_persistent_volume.awx_projects' 'awx-projects-pv'
# tofu import 'module.awx.kubernetes_persistent_volume_claim.awx_projects' 'awx/my-awx-projects'
# tofu import 'module.awx.kubernetes_manifest.awx_cr' 'apiVersion=awx.ansible.com/v1beta1,kind=AWX,namespace=awx,name=my-awx'
# =============================================================================

resource "kubernetes_namespace" "awx" {
  metadata {
    name = "awx"
    labels = merge(var.common_labels, {
      app = "awx"
    })
  }
}

resource "kubernetes_storage_class" "nfs_sc" {
  metadata {
    name = "nfs-sc"
  }
  storage_provisioner    = "kubernetes.io/no-provisioner"
  reclaim_policy         = "Retain"
  volume_binding_mode    = "Immediate"
  allow_volume_expansion = true
}

resource "kubernetes_persistent_volume" "awx_postgres" {
  metadata {
    name = "awx-postgres-data-pv"
    labels = {
      type = "awx-postgres"
    }
  }
  spec {
    capacity = {
      storage = var.awx_postgres_storage_size
    }
    access_modes                     = ["ReadWriteOnce"]
    storage_class_name               = "nfs-sc"
    persistent_volume_reclaim_policy = "Retain"
    persistent_volume_source {
      nfs {
        server = var.nfs_server
        path   = "${var.nfs_path}/postgres"
      }
    }
  }
}

resource "kubernetes_persistent_volume" "awx_projects" {
  metadata {
    name = "awx-projects-pv"
    labels = {
      type = "awx-projects"
    }
  }
  spec {
    capacity = {
      storage = var.awx_projects_storage_size
    }
    access_modes                     = ["ReadWriteMany"]
    storage_class_name               = "nfs-sc"
    persistent_volume_reclaim_policy = "Retain"
    persistent_volume_source {
      nfs {
        server = var.nfs_server
        path   = "${var.nfs_path}/projects"
      }
    }
  }
}

resource "kubernetes_persistent_volume_claim" "awx_projects" {
  metadata {
    name      = "my-awx-projects"
    namespace = kubernetes_namespace.awx.metadata[0].name
  }
  spec {
    access_modes       = ["ReadWriteMany"]
    storage_class_name = "nfs-sc"
    resources {
      requests = {
        storage = var.awx_projects_storage_size
      }
    }
    volume_name = kubernetes_persistent_volume.awx_projects.metadata[0].name
  }
}

resource "kubernetes_manifest" "awx_cr" {
  manifest = {
    apiVersion = "awx.ansible.com/v1beta1"
    kind       = "AWX"
    metadata = {
      name      = "my-awx"
      namespace = kubernetes_namespace.awx.metadata[0].name
    }
    spec = {
      service_type                 = "nodeport"
      projects_persistence         = true
      projects_existing_claim      = kubernetes_persistent_volume_claim.awx_projects.metadata[0].name
      projects_storage_access_mode = "ReadWriteMany"
      projects_storage_size        = var.awx_projects_storage_size
      postgres_storage_class       = ""
      postgres_data_volume_init    = true
      postgres_storage_requirements = {
        requests = {
          storage = var.awx_postgres_storage_size
        }
      }
      web_resource_requirements = {
        limits   = { cpu = "1", memory = "2Gi" }
        requests = { cpu = "500m", memory = "1Gi" }
      }
      task_resource_requirements = {
        limits   = { cpu = "1", memory = "2Gi" }
        requests = { cpu = "500m", memory = "1Gi" }
      }
      postgres_resource_requirements = {
        limits   = { cpu = "500m", memory = "1Gi" }
        requests = { cpu = "250m", memory = "512Mi" }
      }
      ee_resource_requirements = {
        limits   = { cpu = "500m", memory = "1Gi" }
        requests = { cpu = "250m", memory = "512Mi" }
      }
      extra_settings = [
        {
          setting = "CSRF_TRUSTED_ORIGINS"
          value   = jsonencode(["https://awx.${var.domain}"])
        }
      ]
    }
  }
  depends_on = [
    kubernetes_persistent_volume_claim.awx_projects,
    kubernetes_persistent_volume.awx_postgres
  ]
}

# -----------------------------------------------------------------------------
# AWX Pod Disruption Budgets
# -----------------------------------------------------------------------------
resource "kubernetes_pod_disruption_budget_v1" "awx_postgres" {
  metadata {
    name      = "awx-postgres-pdb"
    namespace = kubernetes_namespace.awx.metadata[0].name
    labels    = var.common_labels
  }

  spec {
    min_available = "1"
    selector {
      match_labels = {
        "app.kubernetes.io/name"     = "postgres-15"
        "app.kubernetes.io/instance" = "postgres-15-my-awx"
      }
    }
  }
}

resource "kubernetes_pod_disruption_budget_v1" "awx_web" {
  metadata {
    name      = "awx-web-pdb"
    namespace = kubernetes_namespace.awx.metadata[0].name
    labels    = var.common_labels
  }

  spec {
    min_available = "1"
    selector {
      match_labels = {
        "app.kubernetes.io/name" = "my-awx-web"
      }
    }
  }
}

resource "kubernetes_pod_disruption_budget_v1" "awx_task" {
  metadata {
    name      = "awx-task-pdb"
    namespace = kubernetes_namespace.awx.metadata[0].name
    labels    = var.common_labels
  }

  spec {
    min_available = "1"
    selector {
      match_labels = {
        "app.kubernetes.io/name" = "my-awx-task"
      }
    }
  }
}
