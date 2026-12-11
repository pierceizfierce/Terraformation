# vsphere_distributed_port_group: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `active_uplinks` | `["list","string"]` | optional, computed/defaultable | List of active uplinks used for load balancing, matching the names of the uplinks assigned in the DVS. |
| `allow_forged_transmits` | `"bool"` | optional, computed/defaultable | Controls whether or not the virtual network adapter is allowed to send network traffic with a different MAC address than that of its own. |
| `allow_mac_changes` | `"bool"` | optional, computed/defaultable | Controls whether or not the Media Access Control (MAC) address can be changed. |
| `allow_promiscuous` | `"bool"` | optional, computed/defaultable | Enable promiscuous mode on the network. This flag indicates whether or not all traffic is seen on a given port. |
| `auto_expand` | `"bool"` | optional | Auto-expands the port group beyond the port count configured in number_of_ports when necessary. |
| `block_all_ports` | `"bool"` | optional, computed/defaultable | Indicates whether to block all ports by default. |
| `block_override_allowed` | `"bool"` | optional | Allow the blocked setting of an individual port to override the setting in the portgroup. |
| `check_beacon` | `"bool"` | optional, computed/defaultable | Enable beacon probing on the ports this policy applies to. |
| `config_version` | `"string"` | computed-only | Version string of the configuration that this spec is trying to change. |
| `custom_attributes` | `["map","string"]` | optional | A list of custom attributes to set on this resource. |
| `description` | `"string"` | optional | The description of the portgroup. |
| `directpath_gen2_allowed` | `"bool"` | optional, computed/defaultable | Allow VMDirectPath Gen2 on the ports this policy applies to. |
| `distributed_virtual_switch_uuid` | `"string"` | required | The UUID of the DVS to attach this port group to. |
| `egress_shaping_average_bandwidth` | `"number"` | optional, computed/defaultable | The average egress bandwidth in bits per second if egress shaping is enabled on the port. |
| `egress_shaping_burst_size` | `"number"` | optional, computed/defaultable | The maximum egress burst size allowed in bytes if egress shaping is enabled on the port. |
| `egress_shaping_enabled` | `"bool"` | optional, computed/defaultable | True if the traffic shaper is enabled for egress traffic on the port. |
| `egress_shaping_peak_bandwidth` | `"number"` | optional, computed/defaultable | The peak egress bandwidth during bursts in bits per second if egress traffic shaping is enabled on the port. |
| `failback` | `"bool"` | optional, computed/defaultable | If true, the teaming policy will re-activate failed interfaces higher in precedence when they come back up. |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `ingress_shaping_average_bandwidth` | `"number"` | optional, computed/defaultable | The average ingress bandwidth in bits per second if ingress shaping is enabled on the port. |
| `ingress_shaping_burst_size` | `"number"` | optional, computed/defaultable | The maximum ingress burst size allowed in bytes if ingress shaping is enabled on the port. |
| `ingress_shaping_enabled` | `"bool"` | optional, computed/defaultable | True if the traffic shaper is enabled for ingress traffic on the port. |
| `ingress_shaping_peak_bandwidth` | `"number"` | optional, computed/defaultable | The peak ingress bandwidth during bursts in bits per second if ingress traffic shaping is enabled on the port. |
| `key` | `"string"` | computed-only | The generated UUID of the portgroup. |
| `lacp_enabled` | `"bool"` | optional, computed/defaultable | Whether or not to enable LACP on all uplink ports. |
| `lacp_mode` | `"string"` | optional, computed/defaultable | The uplink LACP mode to use. Can be one of active or passive. |
| `live_port_moving_allowed` | `"bool"` | optional | Allow a live port to be moved in and out of the portgroup. |
| `name` | `"string"` | required | The name of the portgroup. |
| `netflow_enabled` | `"bool"` | optional, computed/defaultable | Indicates whether to enable netflow on all ports. |
| `netflow_override_allowed` | `"bool"` | optional | Allow the enabling or disabling of Netflow on a port, contrary to the policy in the portgroup. |
| `network_resource_pool_key` | `"string"` | optional | The key of a network resource pool to associate with this portgroup. |
| `network_resource_pool_override_allowed` | `"bool"` | optional | Allow the network resource pool of an individual port to override the setting in the portgroup. |
| `notify_switches` | `"bool"` | optional, computed/defaultable | If true, the teaming policy will notify the broadcast network of a NIC failover, triggering cache updates. |
| `number_of_ports` | `"number"` | optional, computed/defaultable | The number of ports in this portgroup. The DVS will expand and shrink by modifying this setting. |
| `port_config_reset_at_disconnect` | `"bool"` | optional | Reset the setting of any ports in this portgroup back to the default setting when the port disconnects. |
| `port_name_format` | `"string"` | optional | A template string to use when creating ports in the portgroup. |
| `port_private_secondary_vlan_id` | `"number"` | optional, computed/defaultable | The secondary VLAN ID for this port. |
| `security_policy_override_allowed` | `"bool"` | optional | Allow security policy settings on a port to override those on the portgroup. |
| `shaping_override_allowed` | `"bool"` | optional | Allow the traffic shaping policies of an individual port to override the settings in the portgroup. |
| `standby_uplinks` | `["list","string"]` | optional, computed/defaultable | List of standby uplinks used for load balancing, matching the names of the uplinks assigned in the DVS. |
| `tags` | `["set","string"]` | optional | A list of tag IDs to apply to this object. |
| `teaming_policy` | `"string"` | optional, computed/defaultable | The network adapter teaming policy. Can be one of loadbalance_ip, loadbalance_srcmac, loadbalance_srcid, failover_explicit, or loadbalance_loadbased. |
| `traffic_filter_override_allowed` | `"bool"` | optional | Allow any filter policies set on the individual port to override those in the portgroup. |
| `tx_uplink` | `"bool"` | optional, computed/defaultable | If true, a copy of packets sent to the switch will always be forwarded to an uplink in addition to the regular packet forwarded done by the switch. |
| `type` | `"string"` | optional | The type of portgroup. Can be one of earlyBinding (static) or ephemeral. |
| `uplink_teaming_override_allowed` | `"bool"` | optional | Allow the uplink teaming policies on a port to override those on the portgroup. |
| `vlan_id` | `"number"` | optional, computed/defaultable | The VLAN ID for single VLAN mode. 0 denotes no VLAN. |
| `vlan_override_allowed` | `"bool"` | optional | Allow the VLAN configuration on a port to override those on the portgroup. |
| `vlan_range` | nested block | set; min=0; max=unspecified | Consult provider docs for interactions |
| `vlan_range.max_vlan` | `"number"` | required | The minimum VLAN to use in the range. |
| `vlan_range.min_vlan` | `"number"` | required | The minimum VLAN to use in the range. |
