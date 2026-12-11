mock_provider "kubernetes" {}
run "disabled_by_default" {
  command = plan
  assert {
    condition     = length(kubernetes_horizontal_pod_autoscaler_v2.example) == 0
    error_message = "Default must not create resources."
  }
}
run "approved_mock_plan" {
  command = plan
  variables { enable_lab = true }
  assert {
    condition     = length(kubernetes_horizontal_pod_autoscaler_v2.example) == 1
    error_message = "Expected exactly one resource in mock plan."
  }
}
