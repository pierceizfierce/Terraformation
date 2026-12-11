# Unassociated NSG. Azure built-in default rules still apply; review effective rules before attaching.
resource "azurerm_network_security_group" "example" {
  count               = var.enable_lab ? 1 : 0
  name                = var.name
  resource_group_name = var.resource_group
  location            = var.location
  security_rule {
    name                       = "approved-app-ingress"
    priority                   = var.priority
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = tostring(var.port)
    source_address_prefix      = var.source_cidr
    destination_address_prefix = "*"
  }
  tags = var.tags
}
