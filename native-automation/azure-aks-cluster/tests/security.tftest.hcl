# Mocked provider plan only; no subscription or cloud credentials are used.
mock_provider "azurerm" {}
variables {
  subscription_id        = "11111111-2222-4333-8444-555555555555"
  admin_group_object_ids = ["aaaaaaaa-bbbb-4ccc-8ddd-eeeeeeeeeeee"]
}
run "private_cluster" {
  command = plan
  assert {
    condition     = azurerm_kubernetes_cluster.lab.private_cluster_enabled && azurerm_kubernetes_cluster.lab.local_account_disabled
    error_message = "AKS control plane must be private and local accounts disabled."
  }
  assert {
    condition     = azurerm_kubernetes_cluster.lab.network_profile[0].network_plugin_mode == "overlay" && azurerm_kubernetes_cluster.lab.network_profile[0].network_data_plane == "cilium"
    error_message = "Expected Azure overlay and Cilium data plane."
  }
}
run "reject_bad_capacity" {
  command = plan
  variables { system_nodes = 0 }
  expect_failures = [var.system_nodes]
}
