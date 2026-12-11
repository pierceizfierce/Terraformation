# Example for Storage Blob only; requires existing subnet, service, DNS zone linked to clients and permission for connection approval. Disable storage public access separately after private validation.
resource "azurerm_private_endpoint" "example" {
  count               = var.enable_lab ? 1 : 0
  name                = var.name
  resource_group_name = var.resource_group
  location            = var.location
  subnet_id           = var.subnet_id
  private_service_connection {
    name                           = "storage-blob"
    private_connection_resource_id = var.service_id
    subresource_names              = ["blob"]
    is_manual_connection           = false
  }
  private_dns_zone_group {
    name                 = "storage"
    private_dns_zone_ids = [var.dns_zone_id]
  }
  tags = var.tags
}
