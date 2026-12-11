# Assigns Reader at a resource-group scope to an existing approved service principal object ID, not application/client ID. Review effective inherited roles and approval before applying.
resource "azurerm_role_assignment" "example" {
  count                = var.enable_lab ? 1 : 0
  scope                = var.scope_id
  role_definition_name = "Reader"
  principal_id         = var.principal_id
  principal_type       = "ServicePrincipal"
}
