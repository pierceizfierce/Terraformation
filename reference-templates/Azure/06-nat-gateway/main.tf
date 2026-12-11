# Creates unassociated NAT gateway; requires separately approved public IP/prefix and subnet associations to work. Incurs charges.
resource "azurerm_nat_gateway" "example" {
  count                   = var.enable_lab ? 1 : 0
  name                    = var.name
  resource_group_name     = var.resource_group
  location                = var.location
  sku_name                = "Standard"
  idle_timeout_in_minutes = var.idle_timeout_minutes
  tags                    = var.tags
}
