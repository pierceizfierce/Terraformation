# Existing approved vCenter inventory IDs and template required; match template disk and guest settings. Use private isolated port group, trusted vCenter CA and scoped privileges. Review clone, IP customization, snapshot/backup and power-on behavior; mock plan does not validate vCenter inventory.
resource "vsphere_virtual_machine" "example" {
  count            = var.enable_lab ? 1 : 0
  name             = var.name
  resource_pool_id = var.resource_pool_id
  datastore_id     = var.datastore_id
  num_cpus         = var.num_cpus
  memory           = var.memory_mb
  guest_id         = var.guest_id
  network_interface {
    network_id   = var.network_id
    adapter_type = "vmxnet3"
  }
  disk {
    label            = "disk0"
    size             = 40
    thin_provisioned = true
  }
  clone { template_uuid = var.template_uuid }
  wait_for_guest_ip_timeout  = 0
  wait_for_guest_net_timeout = 0
}
