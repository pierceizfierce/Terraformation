# Private AKS with Entra RBAC and assigned identity. Existing resource group, node subnet, scoped identity permissions and Entra group required. Validate pod/service ranges, private DNS and egress. Standard load-balancer outbound uses public egress IP, not a public API.
resource "azurerm_kubernetes_cluster" "example" {
  count                               = var.enable_lab ? 1 : 0
  name                                = var.name
  location                            = var.location
  resource_group_name                 = var.resource_group
  dns_prefix                          = var.name
  private_cluster_enabled             = true
  private_cluster_public_fqdn_enabled = false
  local_account_disabled              = true
  role_based_access_control_enabled   = true
  oidc_issuer_enabled                 = true
  workload_identity_enabled           = true
  sku_tier                            = "Standard"
  azure_active_directory_role_based_access_control {
    azure_rbac_enabled     = true
    admin_group_object_ids = [var.admin_group_id]
  }
  identity {
    type         = "UserAssigned"
    identity_ids = [var.identity_id]
  }
  network_profile {
    network_plugin      = "azure"
    network_plugin_mode = "overlay"
    network_data_plane  = "cilium"
    network_policy      = "cilium"
    pod_cidr            = var.pod_cidr
    service_cidr        = var.service_cidr
    dns_service_ip      = cidrhost(var.service_cidr, 10)
    load_balancer_sku   = "standard"
    outbound_type       = "loadBalancer"
  }
  default_node_pool {
    name                         = "system"
    vm_size                      = var.vm_size
    node_count                   = var.node_count
    vnet_subnet_id               = var.subnet_id
    node_public_ip_enabled       = false
    only_critical_addons_enabled = true
  }
  tags = var.tags
}
