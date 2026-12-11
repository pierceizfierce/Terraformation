# Resolver container only. Add inbound/outbound endpoints on separate delegated subnets, forwarding ruleset, suffix targets and reviewed VNet links separately. Prevent forwarding loops, verify UDP/TCP 53 and return routing; see separate native automation project for composed example.
resource "azurerm_private_dns_resolver" "example" {
  count               = var.enable_lab ? 1 : 0
  name                = var.name
  resource_group_name = var.resource_group
  location            = var.location
  virtual_network_id  = var.vnet_id
  tags                = var.tags
}
