# Requires an existing resource group. Use separate subnet resources instead of mixing inline subnets.
resource "azurerm_virtual_network" "example" {
  count               = var.enable_lab ? 1 : 0
  name                = var.name
  resource_group_name = var.resource_group
  location            = var.location
  address_space       = [var.cidr]
  tags                = var.tags
}
