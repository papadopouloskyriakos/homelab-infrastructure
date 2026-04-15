# -----------------------------------------------------------------------------
# Grafana Dashboard ConfigMaps
# -----------------------------------------------------------------------------
# Provisioned via the Grafana sidecar, which watches for ConfigMaps
# with label grafana_dashboard=1 in the monitoring namespace.
# Dashboard JSON files are stored in the dashboards/ directory.
# -----------------------------------------------------------------------------

resource "kubernetes_config_map" "grafana_dashboard_chatops_platform" {
  metadata {
    name      = "grafana-dashboard-chatops-platform"
    namespace = "monitoring"
    labels = {
      grafana_dashboard = "1"
    }
  }
  data = {
    "chatops-platform.json" = file("${path.module}/dashboards/chatops-platform.json")
  }
}

resource "kubernetes_config_map" "grafana_dashboard_infra_overview" {
  metadata {
    name      = "grafana-dashboard-infra-overview"
    namespace = "monitoring"
    labels = {
      grafana_dashboard = "1"
    }
  }
  data = {
    "infra-overview.json" = file("${path.module}/dashboards/infra-overview.json")
  }
}

resource "kubernetes_config_map" "grafana_dashboard_infra_project" {
  metadata {
    name      = "grafana-dashboard-infra-project"
    namespace = "monitoring"
    labels = {
      grafana_dashboard = "1"
    }
  }
  data = {
    "infra-project.json" = file("${path.module}/dashboards/infra-project.json")
  }
}

resource "kubernetes_config_map" "grafana_dashboard_meshsat_project" {
  metadata {
    name      = "grafana-dashboard-meshsat-project"
    namespace = "monitoring"
    labels = {
      grafana_dashboard = "1"
    }
  }
  data = {
    "meshsat-project.json" = file("${path.module}/dashboards/meshsat-project.json")
  }
}

resource "kubernetes_config_map" "grafana_dashboard_cubeos_project" {
  metadata {
    name      = "grafana-dashboard-cubeos-project"
    namespace = "monitoring"
    labels = {
      grafana_dashboard = "1"
    }
  }
  data = {
    "cubeos-project.json" = file("${path.module}/dashboards/cubeos-project.json")
  }
}

resource "kubernetes_config_map" "grafana_dashboard_chaos_engineering" {
  metadata {
    name      = "grafana-dashboard-chaos-engineering"
    namespace = "monitoring"
    labels = {
      grafana_dashboard = "1"
    }
  }
  data = {
    "chaos-engineering.json" = file("${path.module}/dashboards/chaos-engineering.json")
  }
}
