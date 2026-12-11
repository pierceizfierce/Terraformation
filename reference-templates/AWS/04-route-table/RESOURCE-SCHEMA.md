# aws_route_table: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `arn` | `"string"` | computed-only | See provider docs |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `owner_id` | `"string"` | computed-only | See provider docs |
| `propagating_vgws` | `["set","string"]` | optional, computed/defaultable | See provider docs |
| `route` | `["set",["object",{"carrier_gateway_id":"string","cidr_block":"string","core_network_arn":"string","destination_prefix_list_id":"string","egress_only_gateway_id":"string","gateway_id":"string","ipv6_cidr_block":"string","local_gateway_id":"string","nat_gateway_id":"string","network_interface_id":"string","transit_gateway_id":"string","vpc_endpoint_id":"string","vpc_peering_connection_id":"string"}]]` | optional, computed/defaultable | See provider docs |
| `tags` | `["map","string"]` | optional | See provider docs |
| `tags_all` | `["map","string"]` | optional, computed/defaultable | See provider docs |
| `vpc_id` | `"string"` | required | See provider docs |
| `timeouts` | nested block | single; min=0; max=unspecified | Consult provider docs for interactions |
| `timeouts.create` | `"string"` | optional | See provider docs |
| `timeouts.delete` | `"string"` | optional | See provider docs |
| `timeouts.update` | `"string"` | optional | See provider docs |
