# Virtual network flow logs, not retired NSG flow-log creation. Requires Network Watcher and compatible same-region storage configured for secure service delivery; approved retention and access policy.
resource "azurerm_network_watcher_flow_log" "example" {
  count                = var.enable_lab ? 1 : 0
  name                 = var.name
  network_watcher_name = var.network_watcher_name
  resource_group_name  = var.resource_group
  target_resource_id   = var.vnet_id
  storage_account_id   = var.storage_account_id
  enabled              = true
  version              = 2
  retention_policy {
    enabled = true
    days    = 30
  }
}
