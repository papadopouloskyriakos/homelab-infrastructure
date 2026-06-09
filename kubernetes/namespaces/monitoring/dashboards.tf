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
# Import blocks are in k8s/imports.tf (root module requirement).
# Remove import blocks after first successful apply.
# -----------------------------------------------------------------------------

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

resource "kubernetes_config_map" "grafana_dashboard_rag_observability" {
  metadata {
    name      = "grafana-dashboard-rag-observability"
    namespace = "monitoring"
    labels = {
      grafana_dashboard = "1"
    }
  }
  data = {
    "rag-observability.json" = file("${path.module}/dashboards/rag-observability.json")
  }
}

# IFRNLLEI01PRD-654 teacher-agent loop — 12-panel dashboard fed by
# /var/lib/node_exporter/textfile_collector/learning_progress.prom
# (cron scripts/write-learning-metrics.sh on nlclaude01, */5).
resource "kubernetes_config_map" "grafana_dashboard_teacher_agent" {
  metadata {
    name      = "grafana-dashboard-teacher-agent"
    namespace = "monitoring"
    labels = {
      grafana_dashboard = "1"
    }
  }
  data = {
    "teacher-agent.json" = file("${path.module}/dashboards/teacher-agent.json")
  }
}

# finops · spending-behavior dashboard v2.1 (Net-13M stat uses dashboard time window for consistency)
resource "kubernetes_config_map" "grafana_dashboard_finops_behavior" {
  metadata {
    name      = "grafana-dashboard-finops-behavior"
    namespace = "monitoring"
    labels = {
      grafana_dashboard = "1"
    }
  }
  data = {
    "finops-behavior.json" = file("${path.module}/dashboards/finops-behavior.json")
  }
}

# My Money — where I stand v9.1 (calm single-page redesign: single-hue blue, plain-word
# value mappings, variance-first, bar gauge over radial — research-backed, ASD/ADHD-friendly)
# v9.1: fix category bar gauges (values:true + field regex) — Playwright audit caught them
# collapsing to a single reduced value instead of one labelled bar per category.
resource "kubernetes_config_map" "grafana_dashboard_finops_simple" {
  metadata {
    name      = "grafana-dashboard-finops-simple"
    namespace = "monitoring"
    labels = {
      grafana_dashboard = "1"
    }
  }
  data = {
    "finops-simple.json" = file("${path.module}/dashboards/finops-simple.json")
  }
}

# My Money — details (drill-down for finops-simple: big expenses, 6-mo category avg,
# YoY changes, savings trajectory, Wallos subscriptions, debt payoff)
resource "kubernetes_config_map" "grafana_dashboard_finops_details" {
  metadata {
    name      = "grafana-dashboard-finops-details"
    namespace = "monitoring"
    labels = {
      grafana_dashboard = "1"
    }
  }
  data = {
    "finops-details.json" = file("${path.module}/dashboards/finops-details.json")
  }
}

# finops-simple: real subscriptions (Wallos snapshot wallos_subs) + "what changed" YoY panel — 2026-06-08
