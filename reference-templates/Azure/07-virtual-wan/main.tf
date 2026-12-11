# WAN only; hubs, gateway, connections and route propagation are separate. Branch-to-branch traffic disabled by default.
resource "azurerm_virtual_wan" "example" {
  count                          = var.enable_lab ? 1 : 0
  name                           = var.name
  resource_group_name            = var.resource_group
  location                       = var.location
  type                           = "Standard"
  allow_branch_to_branch_traffic = false
  tags                           = var.tags
}
