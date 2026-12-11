# azurerm_route_server: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `branch_to_branch_traffic_enabled` | `"bool"` | optional | See provider docs |
| `hub_routing_preference` | `"string"` | optional | See provider docs |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `location` | `"string"` | required | See provider docs |
| `name` | `"string"` | required | See provider docs |
| `public_ip_address_id` | `"string"` | required | See provider docs |
| `resource_group_name` | `"string"` | required | See provider docs |
| `routing_state` | `"string"` | computed-only | See provider docs |
| `sku` | `"string"` | required | See provider docs |
| `subnet_id` | `"string"` | required | See provider docs |
| `tags` | `["map","string"]` | optional | See provider docs |
| `virtual_router_asn` | `"number"` | computed-only | See provider docs |
| `virtual_router_ips` | `["set","string"]` | computed-only | See provider docs |
| `timeouts` | nested block | single; min=0; max=unspecified | Consult provider docs for interactions |
| `timeouts.create` | `"string"` | optional | See provider docs |
| `timeouts.delete` | `"string"` | optional | See provider docs |
| `timeouts.read` | `"string"` | optional | See provider docs |
| `timeouts.update` | `"string"` | optional | See provider docs |
