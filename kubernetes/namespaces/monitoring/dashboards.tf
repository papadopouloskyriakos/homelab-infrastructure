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

# My Money — UNIFIED dashboard (uid finops). Fuses the former finops-simple +
# (2026-08-10: + Projects&AI pay-cycle table, folder-OCR status, online-services slug rename)
# (2026-08-10 r2: audit fixes — JOIN labels from categories.name, total-first cycle table)
# (2026-09-18: Projects&AI table + project-robotics — the Microduck build, first shows once the Sep card month completes)
# (2026-10-05: + project-phone-assistant; the table now takes every project-% slug, so a new project shows without an edit)
# (2026-12-10b: three panels one row taller so no line is cut off; takeaway title says AMEX orders are not counted)
# (2026-12-10: debt-first top section — what I owe now / next dates / the way out, from finops migration 023 tables cash_facts, cash_dates, period_plan; 'this month' panels now run on the pay period (since the last UWV payday); removed the pace column, the groceries plan row, 'Spare each month', 'Months to clear' and the stale 2025-vs-2026 table; English headers; recurring charges read from the real card rows instead of the stale Wallos copy)
# (2026-10-09: finops migration 022 — v_spend_canonical now also carries REFUND credits (they net in every SUM); "Biggest expenses this month" lists debits only, `AND base_amount < 0`)
# finops-details + finops-behavior into ONE page: calm single-hue blue, plain-word
# value mappings, variance-first, live SQL on the ledger, 30-min auto-refresh.
# Sections: ① right now ② this month ③ where it goes ④ trends ⑤ data health.
resource "kubernetes_config_map" "grafana_dashboard_finops" {
  metadata {
    name      = "grafana-dashboard-finops"
    namespace = "monitoring"
    labels = {
      grafana_dashboard = "1"
    }
  }
  data = {
    "finops.json" = file("${path.module}/dashboards/finops.json")
  }
}

# finops-simple: real subscriptions (Wallos snapshot wallos_subs) + "what changed" YoY panel — 2026-06-08
# finops: food-targets panel + deterministic Dutch number format (de_DE in SQL) — 2026-06-11
# finops: stat panels with string values need reduceOptions.fields=/.*/ — 2026-06-11
# finops: bargauges -> hidden-value bars + Dutch string amounts (audit iteration 3) — 2026-06-11
# finops: 🛍️ Online orders section (v_orders: Amazon/Thuisbezorgd/eBay/bol/AH/AliExpress/Flink from email receipts) — 2026-06-22
# finops: spend panels now read v_spend_canonical / v_income_canonical (ledger migration 016) — 2026-07-27
# finops: 🏷️ staples-on-bonus table (retail_offers × product_match, ledger migration 017 Bonusradar; AH mobile API weekly feed; '—' price = multi-buy mechanism) — 2026-07-29
# finops: 🧰 eBay deep-dive sub-section (9 panels: all-time/refunds/night-checkout stats, per-year bars, top buys, sellers, checkout-hour histogram; reads ebay_orders + ebay_export_payments, ledger migration 020 eBay data export; divider text fits h=2) — 2026-08-17
# finops: finops.json re-normalized to indent=2 (the 2026-07-29 panel commit accidentally rewrote the whole file at indent=1, poisoning diffs) — 2026-07-29
#   Health audit P0 #3 / P1 #6: 9 copies of an "exclude the ING credit-card bill" clause plus four
#   inconsistent account scopes meant this dashboard reported EUR 1.790,34 for July while the weekly
#   digest reported EUR 4.871,69. The card feed froze 2026-05-04, so the exclusion (correct while the
#   itemised feed was live) left NEITHER leg counted — understating July by 69%. The definition now
#   lives once, in the database view, and both surfaces read it.
# finops: 🛒 most-bought groceries panel (ah_invoice_items + flink_order_items, receipt-level) — 2026-06-21
# finops: 🎯 food-targets 'spent so far' now = bank charges + un-charged online orders (order_recon recon='no_bank_charge', Flink/AH→groceries, Thuisbezorgd→takeaway) so card-paid grocery orders count from receipt emails before the ING-card PDF lands; self-nets once reconciled — 2026-07-16

# Agora — finops-agora paper-trading cockpit (uid agora). NAV-vs-index race, open
# prediction ledger, methodology scoreboard, verdict history, pipeline health, and (2026-06-12)
# the research-integrity layer: Road-to-real-money (gate/DSR/fragility), portfolio risk + breaker,
# overfitting guard (purged CV + PBO + synthetic backtests), optimal trading rules, meta-allocator,
# meta-labeling. 17 panels. Reads finops_agora.* via the finops-ledger datasource (grafana_ro).
resource "kubernetes_config_map" "grafana_dashboard_agora" {
  metadata {
    name      = "grafana-dashboard-agora"
    namespace = "monitoring"
    labels = {
      grafana_dashboard = "1"
    }
  }
  data = {
    "agora.json" = file("${path.module}/dashboards/agora.json")
  }
}

# Proxmox via Prometheus (grafana.com 10347 rev5, adapted 2026-08-25): nodes /
# guests / storage from the pve-exporter job (scrape-estate.tf). Datasource
# pinned to uid "prometheus" like the other dashboards.
resource "kubernetes_config_map" "grafana_dashboard_proxmox_via_prometheus" {
  metadata {
    name      = "grafana-dashboard-proxmox-via-prometheus"
    namespace = "monitoring"
    labels = {
      grafana_dashboard = "1"
    }
  }
  data = {
    "proxmox-via-prometheus.json" = file("${path.module}/dashboards/proxmox-via-prometheus.json")
  }
}
