# Creates empty new vDS in existing datacenter. Requires appropriate vCenter licensing and permissions; never migrate existing hosts, vmkernel ports or management uplinks automatically. Review teaming, VLAN, native VLAN, uplink redundancy and rollback separately.
resource "vsphere_distributed_virtual_switch" "example" {
  count         = var.enable_lab ? 1 : 0
  name          = var.name
  datacenter_id = var.datacenter_id
  uplinks       = ["uplink1", "uplink2"]
  max_mtu       = 1500
  # No ESXi host or physical adapter mappings to prevent management-network disruption.
  contact_name   = "Network Operations"
  contact_detail = "netops@example.com"
}
