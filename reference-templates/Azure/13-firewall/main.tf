# Requires dedicated AzureFirewallSubnet and compatible Standard static public IP, policy and logging. Firewall only; UDRs, workload association, symmetric routing and rollback separate.
resource "azurerm_firewall" "example" {
  count               = var.enable_lab ? 1 : 0
  name                = var.name
  resource_group_name = var.resource_group
  location            = var.location
  sku_name            = "AZFW_VNet"
  sku_tier            = "Standard"
  firewall_policy_id  = var.policy_id
  ip_configuration {
    name                 = "primary"
    subnet_id            = var.subnet_id
    public_ip_address_id = var.public_ip_id
  }
  tags = var.tags
}
