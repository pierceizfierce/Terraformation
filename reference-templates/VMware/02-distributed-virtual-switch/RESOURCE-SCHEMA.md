# vsphere_distributed_virtual_switch: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `active_uplinks` | `["list","string"]` | optional, computed/defaultable | List of active uplinks used for load balancing, matching the names of the uplinks assigned in the DVS. |
| `allow_forged_transmits` | `"bool"` | optional, computed/defaultable | Controls whether or not the virtual network adapter is allowed to send network traffic with a different MAC address than that of its own. |
| `allow_mac_changes` | `"bool"` | optional, computed/defaultable | Controls whether or not the Media Access Control (MAC) address can be changed. |
| `allow_promiscuous` | `"bool"` | optional, computed/defaultable | Enable promiscuous mode on the network. This flag indicates whether or not all traffic is seen on a given port. |
| `backupnfc_maximum_mbit` | `"number"` | optional, computed/defaultable | The maximum allowed usage for the backupNfc traffic class, in Mbits/sec. |
| `backupnfc_reservation_mbit` | `"number"` | optional, computed/defaultable | The amount of guaranteed bandwidth for the backupNfc traffic class, in Mbits/sec. |
| `backupnfc_share_count` | `"number"` | optional, computed/defaultable | The amount of shares to allocate to the backupNfc traffic class for a custom share level. |
| `backupnfc_share_level` | `"string"` | optional, computed/defaultable | The allocation level for the backupNfc traffic class. Can be one of high, low, normal, or custom. |
| `block_all_ports` | `"bool"` | optional, computed/defaultable | Indicates whether to block all ports by default. |
| `check_beacon` | `"bool"` | optional, computed/defaultable | Enable beacon probing on the ports this policy applies to. |
| `config_version` | `"string"` | computed-only | The version string of the configuration that this spec is trying to change. |
| `contact_detail` | `"string"` | optional | The contact detail for this DVS. |
| `contact_name` | `"string"` | optional | The contact name for this DVS. |
| `custom_attributes` | `["map","string"]` | optional | A list of custom attributes to set on this resource. |
| `datacenter_id` | `"string"` | required | The ID of the datacenter to create this virtual switch in. |
| `description` | `"string"` | optional | The description of the DVS. |
| `directpath_gen2_allowed` | `"bool"` | optional, computed/defaultable | Allow VMDirectPath Gen2 on the ports this policy applies to. |
| `egress_shaping_average_bandwidth` | `"number"` | optional, computed/defaultable | The average egress bandwidth in bits per second if egress shaping is enabled on the port. |
| `egress_shaping_burst_size` | `"number"` | optional, computed/defaultable | The maximum egress burst size allowed in bytes if egress shaping is enabled on the port. |
| `egress_shaping_enabled` | `"bool"` | optional, computed/defaultable | True if the traffic shaper is enabled for egress traffic on the port. |
| `egress_shaping_peak_bandwidth` | `"number"` | optional, computed/defaultable | The peak egress bandwidth during bursts in bits per second if egress traffic shaping is enabled on the port. |
| `failback` | `"bool"` | optional, computed/defaultable | If true, the teaming policy will re-activate failed interfaces higher in precedence when they come back up. |
| `faulttolerance_maximum_mbit` | `"number"` | optional, computed/defaultable | The maximum allowed usage for the faultTolerance traffic class, in Mbits/sec. |
| `faulttolerance_reservation_mbit` | `"number"` | optional, computed/defaultable | The amount of guaranteed bandwidth for the faultTolerance traffic class, in Mbits/sec. |
| `faulttolerance_share_count` | `"number"` | optional, computed/defaultable | The amount of shares to allocate to the faultTolerance traffic class for a custom share level. |
| `faulttolerance_share_level` | `"string"` | optional, computed/defaultable | The allocation level for the faultTolerance traffic class. Can be one of high, low, normal, or custom. |
| `folder` | `"string"` | optional | The folder to create this virtual switch in, relative to the datacenter. |
| `hbr_maximum_mbit` | `"number"` | optional, computed/defaultable | The maximum allowed usage for the hbr traffic class, in Mbits/sec. |
| `hbr_reservation_mbit` | `"number"` | optional, computed/defaultable | The amount of guaranteed bandwidth for the hbr traffic class, in Mbits/sec. |
| `hbr_share_count` | `"number"` | optional, computed/defaultable | The amount of shares to allocate to the hbr traffic class for a custom share level. |
| `hbr_share_level` | `"string"` | optional, computed/defaultable | The allocation level for the hbr traffic class. Can be one of high, low, normal, or custom. |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `ignore_other_pvlan_mappings` | `"bool"` | optional | Whether to ignore existing PVLAN mappings not managed by this resource. |
| `ingress_shaping_average_bandwidth` | `"number"` | optional, computed/defaultable | The average ingress bandwidth in bits per second if ingress shaping is enabled on the port. |
| `ingress_shaping_burst_size` | `"number"` | optional, computed/defaultable | The maximum ingress burst size allowed in bytes if ingress shaping is enabled on the port. |
| `ingress_shaping_enabled` | `"bool"` | optional, computed/defaultable | True if the traffic shaper is enabled for ingress traffic on the port. |
| `ingress_shaping_peak_bandwidth` | `"number"` | optional, computed/defaultable | The peak ingress bandwidth during bursts in bits per second if ingress traffic shaping is enabled on the port. |
| `ipv4_address` | `"string"` | optional | The IPv4 address of the switch. This can be used to see the DVS as a unique device with NetFlow. |
| `iscsi_maximum_mbit` | `"number"` | optional, computed/defaultable | The maximum allowed usage for the iSCSI traffic class, in Mbits/sec. |
| `iscsi_reservation_mbit` | `"number"` | optional, computed/defaultable | The amount of guaranteed bandwidth for the iSCSI traffic class, in Mbits/sec. |
| `iscsi_share_count` | `"number"` | optional, computed/defaultable | The amount of shares to allocate to the iSCSI traffic class for a custom share level. |
| `iscsi_share_level` | `"string"` | optional, computed/defaultable | The allocation level for the iSCSI traffic class. Can be one of high, low, normal, or custom. |
| `lacp_api_version` | `"string"` | optional, computed/defaultable | The Link Aggregation Control Protocol group version in the switch. Can be one of singleLag or multipleLag. |
| `lacp_enabled` | `"bool"` | optional, computed/defaultable | Whether or not to enable LACP on all uplink ports. |
| `lacp_mode` | `"string"` | optional, computed/defaultable | The uplink LACP mode to use. Can be one of active or passive. |
| `link_discovery_operation` | `"string"` | optional | Whether to advertise or listen for link discovery. Valid values are advertise, both, listen, and none. |
| `link_discovery_protocol` | `"string"` | optional | The discovery protocol type. Valid values are cdp and lldp. |
| `management_maximum_mbit` | `"number"` | optional, computed/defaultable | The maximum allowed usage for the management traffic class, in Mbits/sec. |
| `management_reservation_mbit` | `"number"` | optional, computed/defaultable | The amount of guaranteed bandwidth for the management traffic class, in Mbits/sec. |
| `management_share_count` | `"number"` | optional, computed/defaultable | The amount of shares to allocate to the management traffic class for a custom share level. |
| `management_share_level` | `"string"` | optional, computed/defaultable | The allocation level for the management traffic class. Can be one of high, low, normal, or custom. |
| `max_mtu` | `"number"` | optional, computed/defaultable | The maximum MTU on the switch. |
| `multicast_filtering_mode` | `"string"` | optional, computed/defaultable | The multicast filtering mode on the switch. Can be one of legacyFiltering, or snooping. |
| `name` | `"string"` | required | The name for the DVS. Must be unique in the folder that it is being created in. |
| `netflow_active_flow_timeout` | `"number"` | optional | The number of seconds after which active flows are forced to be exported to the collector. |
| `netflow_collector_ip_address` | `"string"` | optional | IP address for the netflow collector, using IPv4 or IPv6. |
| `netflow_collector_port` | `"number"` | optional | The port for the netflow collector. |
| `netflow_enabled` | `"bool"` | optional, computed/defaultable | Indicates whether to enable netflow on all ports. |
| `netflow_idle_flow_timeout` | `"number"` | optional | The number of seconds after which idle flows are forced to be exported to the collector. |
| `netflow_internal_flows_only` | `"bool"` | optional | Whether to limit analysis to traffic that has both source and destination served by the same host. |
| `netflow_observation_domain_id` | `"number"` | optional | The observation Domain ID for the netflow collector. |
| `netflow_sampling_rate` | `"number"` | optional | The ratio of total number of packets to the number of packets analyzed. Set to 0 to disable sampling, meaning that all packets are analyzed. |
| `network_resource_control_enabled` | `"bool"` | optional | Whether or not to enable network resource control, enabling advanced traffic shaping and resource control features. |
| `network_resource_control_version` | `"string"` | optional, computed/defaultable | The network I/O control version to use. Can be one of version2 or version3. |
| `nfs_maximum_mbit` | `"number"` | optional, computed/defaultable | The maximum allowed usage for the nfs traffic class, in Mbits/sec. |
| `nfs_reservation_mbit` | `"number"` | optional, computed/defaultable | The amount of guaranteed bandwidth for the nfs traffic class, in Mbits/sec. |
| `nfs_share_count` | `"number"` | optional, computed/defaultable | The amount of shares to allocate to the nfs traffic class for a custom share level. |
| `nfs_share_level` | `"string"` | optional, computed/defaultable | The allocation level for the nfs traffic class. Can be one of high, low, normal, or custom. |
| `notify_switches` | `"bool"` | optional, computed/defaultable | If true, the teaming policy will notify the broadcast network of a NIC failover, triggering cache updates. |
| `port_private_secondary_vlan_id` | `"number"` | optional, computed/defaultable | The secondary VLAN ID for this port. |
| `standby_uplinks` | `["list","string"]` | optional, computed/defaultable | List of standby uplinks used for load balancing, matching the names of the uplinks assigned in the DVS. |
| `tags` | `["set","string"]` | optional | A list of tag IDs to apply to this object. |
| `teaming_policy` | `"string"` | optional, computed/defaultable | The network adapter teaming policy. Can be one of loadbalance_ip, loadbalance_srcmac, loadbalance_srcid, failover_explicit, or loadbalance_loadbased. |
| `tx_uplink` | `"bool"` | optional, computed/defaultable | If true, a copy of packets sent to the switch will always be forwarded to an uplink in addition to the regular packet forwarded done by the switch. |
| `uplinks` | `["list","string"]` | optional, computed/defaultable | A list of uplink ports. The contents of this list control both the uplink count and names of the uplinks on the DVS across hosts. |
| `vdp_maximum_mbit` | `"number"` | optional, computed/defaultable | The maximum allowed usage for the vdp traffic class, in Mbits/sec. |
| `vdp_reservation_mbit` | `"number"` | optional, computed/defaultable | The amount of guaranteed bandwidth for the vdp traffic class, in Mbits/sec. |
| `vdp_share_count` | `"number"` | optional, computed/defaultable | The amount of shares to allocate to the vdp traffic class for a custom share level. |
| `vdp_share_level` | `"string"` | optional, computed/defaultable | The allocation level for the vdp traffic class. Can be one of high, low, normal, or custom. |
| `version` | `"string"` | optional, computed/defaultable | The version of this virtual switch. Allowed versions are 8.0.3, 8.0.0, 7.0.3, 7.0.2, 7.0.0, 6.6.0, 6.5.0, 6.0.0, 5.5.0, 5.1.0, and 5.0.0. |
| `virtualmachine_maximum_mbit` | `"number"` | optional, computed/defaultable | The maximum allowed usage for the virtualMachine traffic class, in Mbits/sec. |
| `virtualmachine_reservation_mbit` | `"number"` | optional, computed/defaultable | The amount of guaranteed bandwidth for the virtualMachine traffic class, in Mbits/sec. |
| `virtualmachine_share_count` | `"number"` | optional, computed/defaultable | The amount of shares to allocate to the virtualMachine traffic class for a custom share level. |
| `virtualmachine_share_level` | `"string"` | optional, computed/defaultable | The allocation level for the virtualMachine traffic class. Can be one of high, low, normal, or custom. |
| `vlan_id` | `"number"` | optional, computed/defaultable | The VLAN ID for single VLAN mode. 0 denotes no VLAN. |
| `vmotion_maximum_mbit` | `"number"` | optional, computed/defaultable | The maximum allowed usage for the vmotion traffic class, in Mbits/sec. |
| `vmotion_reservation_mbit` | `"number"` | optional, computed/defaultable | The amount of guaranteed bandwidth for the vmotion traffic class, in Mbits/sec. |
| `vmotion_share_count` | `"number"` | optional, computed/defaultable | The amount of shares to allocate to the vmotion traffic class for a custom share level. |
| `vmotion_share_level` | `"string"` | optional, computed/defaultable | The allocation level for the vmotion traffic class. Can be one of high, low, normal, or custom. |
| `vsan_maximum_mbit` | `"number"` | optional, computed/defaultable | The maximum allowed usage for the vsan traffic class, in Mbits/sec. |
| `vsan_reservation_mbit` | `"number"` | optional, computed/defaultable | The amount of guaranteed bandwidth for the vsan traffic class, in Mbits/sec. |
| `vsan_share_count` | `"number"` | optional, computed/defaultable | The amount of shares to allocate to the vsan traffic class for a custom share level. |
| `vsan_share_level` | `"string"` | optional, computed/defaultable | The allocation level for the vsan traffic class. Can be one of high, low, normal, or custom. |
| `host` | nested block | set; min=0; max=unspecified | Consult provider docs for interactions |
| `host.devices` | `["list","string"]` | optional | Name of the physical NIC to be added to the proxy switch. |
| `host.host_system_id` | `"string"` | required | The managed object ID of the host this specification applies to. |
| `pvlan_mapping` | nested block | set; min=0; max=unspecified | Consult provider docs for interactions |
| `pvlan_mapping.primary_vlan_id` | `"number"` | required | The primary VLAN ID. The VLAN IDs of 0 and 4095 are reserved and cannot be used in this property. |
| `pvlan_mapping.pvlan_type` | `"string"` | required | The private VLAN type. Valid values are promiscuous, community and isolated. |
| `pvlan_mapping.secondary_vlan_id` | `"number"` | required | The secondary VLAN ID. The VLAN IDs of 0 and 4095 are reserved and cannot be used in this property. |
| `vlan_range` | nested block | set; min=0; max=unspecified | Consult provider docs for interactions |
| `vlan_range.max_vlan` | `"number"` | required | The minimum VLAN to use in the range. |
| `vlan_range.min_vlan` | `"number"` | required | The minimum VLAN to use in the range. |
