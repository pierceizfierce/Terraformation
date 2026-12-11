# Private zone only. Link reviewed VNets and create approved record sets separately; assess overlapping namespaces, hybrid DNS forwarding and negative caching.
resource "azurerm_private_dns_zone" "example" {
  count               = var.enable_lab ? 1 : 0
  name                = var.name
  resource_group_name = var.resource_group
  tags                = var.tags
}
