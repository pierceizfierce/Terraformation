mock_provider "kubernetes" {}
run "disabled_by_default" {
  command = plan
  assert {
    condition     = length(kubernetes_persistent_volume_claim_v1.example) == 0
    error_message = "Default must not create resources."
  }
}
run "approved_mock_plan" {
  command = plan
  variables { enable_lab = true }
  assert {
    condition     = length(kubernetes_persistent_volume_claim_v1.example) == 1
    error_message = "Expected exactly one resource in mock plan."
  }
}
