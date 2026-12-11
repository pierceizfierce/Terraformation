# Creates new isolated distributed port group only; no NIC or host migration. Existing vDS, approved VLAN allowed on upstream trunks, policy and capacity required. Verify actual vCenter security and teaming policy; do not modify management VLAN.
resource "vsphere_distributed_port_group" "example" {
  count                           = var.enable_lab ? 1 : 0
  name                            = var.name
  distributed_virtual_switch_uuid = var.dvs_uuid
  vlan_id                         = var.vlan_id
  number_of_ports                 = var.port_count
  allow_promiscuous               = false
  allow_forged_transmits          = false
  allow_mac_changes               = false
}
