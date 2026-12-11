# azurerm_virtual_network_peering: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `allow_forwarded_traffic` | `"bool"` | optional | See provider docs |
| `allow_gateway_transit` | `"bool"` | optional | See provider docs |
| `allow_virtual_network_access` | `"bool"` | optional | See provider docs |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `local_subnet_names` | `["list","string"]` | optional | See provider docs |
| `name` | `"string"` | required | See provider docs |
| `only_ipv6_peering_enabled` | `"bool"` | optional | See provider docs |
| `peer_complete_virtual_networks_enabled` | `"bool"` | optional | See provider docs |
| `remote_subnet_names` | `["list","string"]` | optional | See provider docs |
| `remote_virtual_network_id` | `"string"` | required | See provider docs |
| `resource_group_name` | `"string"` | required | See provider docs |
| `triggers` | `["map","string"]` | optional | See provider docs |
| `use_remote_gateways` | `"bool"` | optional | See provider docs |
| `virtual_network_name` | `"string"` | required | See provider docs |
| `timeouts` | nested block | single; min=0; max=unspecified | Consult provider docs for interactions |
| `timeouts.create` | `"string"` | optional | See provider docs |
| `timeouts.delete` | `"string"` | optional | See provider docs |
| `timeouts.read` | `"string"` | optional | See provider docs |
| `timeouts.update` | `"string"` | optional | See provider docs |
