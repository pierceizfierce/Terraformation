mock_provider "azurerm" {}
variables {
  subscription_id = "11111111-2222-4333-8444-555555555555"
  cluster_id      = "/subscriptions/11111111-2222-4333-8444-555555555555/resourceGroups/atlas-lab-rg/providers/Microsoft.ContainerService/managedClusters/atlas-aks-lab"
  node_subnet_id  = "/subscriptions/11111111-2222-4333-8444-555555555555/resourceGroups/atlas-lab-rg/providers/Microsoft.Network/virtualNetworks/atlas-vnet/subnets/aks-nodes"
}
run "bounded_user_pool" {
  command = plan
  assert {
    condition     = azurerm_kubernetes_cluster_node_pool.apps.auto_scaling_enabled && azurerm_kubernetes_cluster_node_pool.apps.mode == "User"
    error_message = "User pool must use bounded autoscaling."
  }
  assert {
    condition     = !azurerm_kubernetes_cluster_node_pool.apps.node_public_ip_enabled
    error_message = "Nodes must not receive public IPs."
  }
}
run "invalid_bounds" {
  command = plan
  variables { capacity = { minimum = 3, initial = 1, maximum = 2 } }
  expect_failures = [var.capacity]
}
