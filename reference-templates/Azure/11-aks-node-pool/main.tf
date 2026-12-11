# Existing AKS cluster, approved private subnet and user pool. Fixed node count; do not mix with autoscaler without explicit lifecycle ownership.
resource "azurerm_kubernetes_cluster_node_pool" "example" {
  count                  = var.enable_lab ? 1 : 0
  name                   = var.name
  kubernetes_cluster_id  = var.cluster_id
  vnet_subnet_id         = var.subnet_id
  vm_size                = var.vm_size
  mode                   = "User"
  node_count             = var.node_count
  node_public_ip_enabled = false
  node_labels            = { workload = "application" }
  upgrade_settings { max_surge = "33%" }
  tags = var.tags
}
