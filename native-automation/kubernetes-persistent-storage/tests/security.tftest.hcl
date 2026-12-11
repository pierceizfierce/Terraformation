mock_provider "kubernetes" {}
variables {
  connection = { kubeconfig_path = "tests/mock-context.yaml", context = "atlas-lab" }

  storage_class = "atlas-csi"
}
run "bounded_pvc" {
  command = plan
  assert {
    condition     = kubernetes_persistent_volume_claim_v1.data.spec[0].resources[0].requests["storage"] == "10Gi" && !kubernetes_persistent_volume_claim_v1.data.wait_until_bound
    error_message = "Expected bounded 10Gi claim and deferred binding."
  }
}
run "reject_oversize_claim" {
  command = plan
  variables { size_gib = 500 }
  expect_failures = [var.size_gib]
}
