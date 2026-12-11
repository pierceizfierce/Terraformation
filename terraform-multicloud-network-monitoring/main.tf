terraform {
  required_version = ">= 1.7.0, < 2.0.0"
}

# Provider-free configuration: Terraform compiles reusable alert rules and
# Grafana dashboard JSON. It does not start servers or create cloud resources.
locals {
  alert_rules = concat([
    {
      alert       = "HybridPathCritical"
      expr        = "hybrid_path_state == 2"
      for         = "2m"
      labels      = { severity = "critical" }
      annotations = { summary = "Hybrid path has a critical observation" }
    },
    {
      alert       = "HybridPathDegraded"
      expr        = "hybrid_path_state == 1"
      for         = "5m"
      labels      = { severity = "warning" }
      annotations = { summary = "Hybrid path degraded" }
    },
    {
      alert       = "HybridTelemetryUnknown"
      expr        = "hybrid_path_state == 3"
      for         = "2m"
      labels      = { severity = "warning" }
      annotations = { summary = "Hybrid path evidence incomplete" }
    },
    {
      alert       = "HybridLatencyHigh"
      expr        = "hybrid_path_latency_ms >= ${var.latency_warn_ms}"
      for         = "5m"
      labels      = { severity = "warning" }
      annotations = { summary = "Probe RTT above threshold" }
    },
    {
      alert       = "HybridLossHigh"
      expr        = "hybrid_path_loss_percent >= ${var.loss_warn_percent}"
      for         = "5m"
      labels      = { severity = "warning" }
      annotations = { summary = "Probe packet loss above threshold" }
    },
    {
      alert       = "HybridTelemetryStale"
      expr        = "time() - hybrid_sample_timestamp_seconds > ${var.stale_seconds}"
      for         = "2m"
      labels      = { severity = "warning" }
      annotations = { summary = "Collector sample timestamp is stale" }
    }
    ], [
    # One absent() rule per expected path, rather than one global check that
    # would miss the loss of one time series while others still exist.
    for path in sort(tolist(var.expected_paths)) : {
      alert       = "HybridPathTelemetryMissing"
      expr        = "absent(hybrid_path_state{path=\"${path}\"})"
      for         = "2m"
      labels      = { severity = "warning", path = path }
      annotations = { summary = "Expected path time series missing" }
    }
  ])
  panel_definitions = [
    { title = "Path status (0 healthy, 1 degraded, 2 critical, 3 unknown)", metric = "hybrid_path_state", unit = "short" },
    { title = "Probe RTT", metric = "hybrid_path_latency_ms", unit = "ms" },
    { title = "Probe packet loss", metric = "hybrid_path_loss_percent", unit = "percent" },
    { title = "Telemetry age", metric = "time() - hybrid_sample_timestamp_seconds", unit = "s" },
  ]
  # Keep the datasource UID explicit; an approved Grafana administrator
  # creates its authenticated Prometheus datasource independently.
  dashboard = {
    uid           = "atlas-hybrid-network"
    title         = "Atlas Hybrid Network Health"
    schemaVersion = 39
    version       = 1
    refresh       = "30s"
    time          = { from = "now-6h", to = "now" }
    tags          = ["network", "hybrid", "terraform"]
    panels = [
      for i, panel in local.panel_definitions : {
        id         = i + 1
        title      = panel.title
        type       = "timeseries"
        datasource = { type = "prometheus", uid = var.datasource_uid }
        gridPos    = { x = (i % 2) * 12, y = floor(i / 2) * 8, w = 12, h = 8 }
        targets = [{
          refId        = "A"
          expr         = panel.metric
          legendFormat = "{{path}}"
          datasource   = { type = "prometheus", uid = var.datasource_uid }
        }]
        fieldConfig = { defaults = { unit = panel.unit }, overrides = [] }
        options     = { legend = { displayMode = "list", placement = "bottom" } }
      }
    ]
  }
}

output "prometheus_rules" {
  description = "JSON-encoded rule file; JSON is valid YAML."
  value       = jsonencode({ groups = [{ name = "hybrid-network", rules = local.alert_rules }] })
}

output "grafana_dashboard" {
  description = "Classic Grafana dashboard JSON for import into an authorized instance."
  value       = jsonencode(local.dashboard)
}
