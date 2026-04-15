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

# -----------------------------------------------------------------------------
# Imported dashboards (previously created via kubectl, now IaC-managed)
# -----------------------------------------------------------------------------

import {
  to = kubernetes_config_map.grafana_dashboard_chatops_subsystem
  id = "monitoring/grafana-dashboard-chatops-subsystem"
}

resource "kubernetes_config_map" "grafana_dashboard_chatops_subsystem" {
  metadata {
    name      = "grafana-dashboard-chatops-subsystem"
    namespace = "monitoring"
    labels = {
      grafana_dashboard = "1"
    }
  }
  data = {
    "chatops-subsystem.json" = file("${path.module}/dashboards/chatops-subsystem.json")
  }
}

import {
  to = kubernetes_config_map.grafana_dashboard_chatsecops_subsystem
  id = "monitoring/grafana-dashboard-chatsecops-subsystem"
}

resource "kubernetes_config_map" "grafana_dashboard_chatsecops_subsystem" {
  metadata {
    name      = "grafana-dashboard-chatsecops-subsystem"
    namespace = "monitoring"
    labels = {
      grafana_dashboard = "1"
    }
  }
  data = {
    "chatsecops-subsystem.json" = file("${path.module}/dashboards/chatsecops-subsystem.json")
  }
}

import {
  to = kubernetes_config_map.grafana_dashboard_chatdevops_subsystem
  id = "monitoring/grafana-dashboard-chatdevops-subsystem"
}

resource "kubernetes_config_map" "grafana_dashboard_chatdevops_subsystem" {
  metadata {
    name      = "grafana-dashboard-chatdevops-subsystem"
    namespace = "monitoring"
    labels = {
      grafana_dashboard = "1"
    }
  }
  data = {
    "chatdevops-subsystem.json" = file("${path.module}/dashboards/chatdevops-subsystem.json")
  }
}

import {
  to = kubernetes_config_map.grafana_dashboard_otel_traces
  id = "monitoring/grafana-dashboard-otel-traces"
}

resource "kubernetes_config_map" "grafana_dashboard_otel_traces" {
  metadata {
    name      = "grafana-dashboard-otel-traces"
    namespace = "monitoring"
    labels = {
      grafana_dashboard = "1"
    }
  }
  data = {
    "otel-traces.json" = file("${path.module}/dashboards/otel-traces.json")
  }
}
