# Private account only; existing or newly approved private endpoint, DNS and data-plane Entra RBAC required. Verify ZRS support, retention policy, cost and approved storage SKU.
resource "azurerm_storage_account" "example" {
  count                           = var.enable_lab ? 1 : 0
  name                            = var.name
  resource_group_name             = var.resource_group
  location                        = var.location
  account_tier                    = "Standard"
  account_replication_type        = "ZRS"
  account_kind                    = "StorageV2"
  min_tls_version                 = "TLS1_2"
  https_traffic_only_enabled      = true
  public_network_access_enabled   = false
  allow_nested_items_to_be_public = false
  shared_access_key_enabled       = false
  default_to_oauth_authentication = true
  blob_properties {
    versioning_enabled = true
    delete_retention_policy { days = 14 }
    container_delete_retention_policy { days = 14 }
  }
  tags = var.tags
}
