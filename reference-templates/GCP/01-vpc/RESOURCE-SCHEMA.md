# google_compute_network: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `auto_create_subnetworks` | `"bool"` | optional | When set to 'true', the network is created in "auto subnet mode" and it will create a subnet for each region automatically across the '10.128.0.0/9' address range. When set to 'false', the network is created in "custom subnet mode" so the user can explicitly connect subnetwork resources. |
| `bgp_always_compare_med` | `"bool"` | optional, computed/defaultable | Enables/disables the comparison of MED across routes with different Neighbor ASNs. This value can only be set if the --bgp-best-path-selection-mode is STANDARD |
| `bgp_best_path_selection_mode` | `"string"` | optional, computed/defaultable | The BGP best selection algorithm to be employed. MODE can be LEGACY or STANDARD. Possible values: ["LEGACY", "STANDARD"] |
| `bgp_inter_region_cost` | `"string"` | optional, computed/defaultable | Choice of the behavior of inter-regional cost and MED in the BPS algorithm. Possible values: ["DEFAULT", "ADD_COST_TO_MED"] |
| `delete_default_routes_on_create` | `"bool"` | optional | If set to 'true', default routes ('0.0.0.0/0') will be deleted immediately after network creation. Defaults to 'false'. |
| `description` | `"string"` | optional | An optional description of this resource. The resource must be recreated to modify this field. |
| `enable_ula_internal_ipv6` | `"bool"` | optional | Enable ULA internal ipv6 on this network. Enabling this feature will assign a /48 from google defined ULA prefix fd20::/20. |
| `gateway_ipv4` | `"string"` | computed-only | The gateway address for default routing out of the network. This value is selected by GCP. |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `internal_ipv6_range` | `"string"` | optional, computed/defaultable | When enabling ula internal ipv6, caller optionally can specify the /48 range they want from the google defined ULA prefix fd20::/20. The input must be a valid /48 ULA IPv6 address and must be within the fd20::/20. Operation will fail if the speficied /48 is already in used by another resource. If the field is not speficied, then a /48 range will be randomly allocated from fd20::/20 and returned via this field. |
| `mtu` | `"number"` | optional, computed/defaultable | Maximum Transmission Unit in bytes. The default value is 1460 bytes. The minimum value for this field is 1300 and the maximum value is 8896 bytes (jumbo frames). Note that packets larger than 1500 bytes (standard Ethernet) can be subject to TCP-MSS clamping or dropped with an ICMP 'Fragmentation-Needed' message if the packets are routed to the Internet or other VPCs with varying MTUs. |
| `name` | `"string"` | required | Name of the resource. Provided by the client when the resource is created. The name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression '[a-z]([-a-z0-9]*[a-z0-9])?' which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash. |
| `network_firewall_policy_enforcement_order` | `"string"` | optional | Set the order that Firewall Rules and Firewall Policies are evaluated. Default value: "AFTER_CLASSIC_FIREWALL" Possible values: ["BEFORE_CLASSIC_FIREWALL", "AFTER_CLASSIC_FIREWALL"] |
| `network_id` | `"string"` | computed-only | The unique identifier for the resource. This identifier is defined by the server. |
| `network_profile` | `"string"` | optional | A full or partial URL of the network profile to apply to this network. This field can be set only at resource creation time. For example, the following are valid URLs: * https://www.googleapis.com/compute/v1/projects/{projectId}/global/networkProfiles/{network_profile_name} * projects/{projectId}/global/networkProfiles/{network_profile_name} |
| `numeric_id` | `"string"` | computed-only, deprecated | The unique identifier for the resource. This identifier is defined by the server. |
| `project` | `"string"` | optional, computed/defaultable | See provider docs |
| `routing_mode` | `"string"` | optional, computed/defaultable | The network-wide routing mode to use. If set to 'REGIONAL', this network's cloud routers will only advertise routes with subnetworks of this network in the same region as the router. If set to 'GLOBAL', this network's cloud routers will advertise routes with all subnetworks of this network, across regions. Possible values: ["REGIONAL", "GLOBAL"] |
| `self_link` | `"string"` | computed-only | See provider docs |
| `params` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `params.resource_manager_tags` | `["map","string"]` | optional | Resource manager tags to be bound to the network. Tag keys and values have the same definition as resource manager tags. Keys must be in the format tagKeys/{tag_key_id}, and values are in the format tagValues/456. |
| `timeouts` | nested block | single; min=0; max=unspecified | Consult provider docs for interactions |
| `timeouts.create` | `"string"` | optional | See provider docs |
| `timeouts.delete` | `"string"` | optional | See provider docs |
| `timeouts.update` | `"string"` | optional | See provider docs |
