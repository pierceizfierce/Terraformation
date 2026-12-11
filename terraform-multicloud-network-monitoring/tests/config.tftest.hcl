# All assertions use Terraform's own plan evaluation, with no external provider.
run "artifact_contract" {
  command = plan

  assert {
    condition     = length(jsondecode(output.prometheus_rules).groups[0].rules) == 9
    error_message = "Expected six common rules and three absence rules."
  }
  assert {
    condition     = length(jsondecode(output.grafana_dashboard).panels) == 4
    error_message = "Expected four dashboard panels."
  }
  assert {
    condition     = alltrue([for p in jsondecode(output.grafana_dashboard).panels : p.datasource.uid == var.datasource_uid])
    error_message = "Datasource UID must be consistent."
  }
  assert {
    condition     = contains([for r in jsondecode(output.prometheus_rules).groups[0].rules : r.expr], "hybrid_path_state == 3")
    error_message = "Unknown state must be monitored."
  }
}
run "custom_inventory_and_threshold" {
  command = plan
  variables {
    expected_paths  = ["lab-private-link"]
    latency_warn_ms = 150
  }
  assert {
    condition     = length(jsondecode(output.prometheus_rules).groups[0].rules) == 7
    error_message = "Expected per-path absence alerts."
  }
  assert {
    condition     = contains([for r in jsondecode(output.prometheus_rules).groups[0].rules : r.expr], "hybrid_path_latency_ms >= 150")
    error_message = "Custom threshold not reflected."
  }
}
run "invalid_loss" {
  command = plan
  variables {
    loss_warn_percent = 101
  }
  expect_failures = [var.loss_warn_percent]
}
run "invalid_path" {
  command = plan
  variables {
    expected_paths = ["bad\"path"]
  }
  expect_failures = [var.expected_paths]
}
