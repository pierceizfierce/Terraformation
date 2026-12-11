# azurerm_virtual_network: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `address_space` | `["set","string"]` | optional | See provider docs |
| `bgp_community` | `"string"` | optional | See provider docs |
| `dns_servers` | `["list","string"]` | optional, computed/defaultable | See provider docs |
| `edge_zone` | `"string"` | optional | See provider docs |
| `flow_timeout_in_minutes` | `"number"` | optional | See provider docs |
| `guid` | `"string"` | computed-only | See provider docs |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `location` | `"string"` | required | See provider docs |
| `name` | `"string"` | required | See provider docs |
| `private_endpoint_vnet_policies` | `"string"` | optional | See provider docs |
| `resource_group_name` | `"string"` | required | See provider docs |
| `subnet` | `["set",["object",{"address_prefixes":["list","string"],"default_outbound_access_enabled":"bool","delegation":["list",["object",{"name":"string","service_delegation":["list",["object",{"actions":["set","string"],"name":"string"}]]}]],"id":"string","name":"string","private_endpoint_network_policies":"string","private_link_service_network_policies_enabled":"bool","route_table_id":"string","security_group":"string","service_endpoint_policy_ids":["set","string"],"service_endpoints":["set","string"]}]]` | optional, computed/defaultable | See provider docs |
| `tags` | `["map","string"]` | optional | See provider docs |
| `ddos_protection_plan` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `ddos_protection_plan.enable` | `"bool"` | required | See provider docs |
| `ddos_protection_plan.id` | `"string"` | required | See provider docs |
| `encryption` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `encryption.enforcement` | `"string"` | required | See provider docs |
| `ip_address_pool` | nested block | list; min=0; max=2 | Consult provider docs for interactions |
| `ip_address_pool.allocated_ip_address_prefixes` | `["list","string"]` | computed-only | See provider docs |
| `ip_address_pool.id` | `"string"` | required | See provider docs |
| `ip_address_pool.number_of_ip_addresses` | `"string"` | required | See provider docs |
| `timeouts` | nested block | single; min=0; max=unspecified | Consult provider docs for interactions |
| `timeouts.create` | `"string"` | optional | See provider docs |
| `timeouts.delete` | `"string"` | optional | See provider docs |
| `timeouts.read` | `"string"` | optional | See provider docs |
| `timeouts.update` | `"string"` | optional | See provider docs |
