# Registry only. Requires separate private endpoint, DNS and scoped workload pull/push roles before use. Premium incurs charges.
resource "azurerm_container_registry" "example" {
  count                         = var.enable_lab ? 1 : 0
  name                          = var.name
  resource_group_name           = var.resource_group
  location                      = var.location
  sku                           = "Premium"
  admin_enabled                 = false
  anonymous_pull_enabled        = false
  public_network_access_enabled = false
  network_rule_bypass_option    = "None"
  tags                          = var.tags
}
