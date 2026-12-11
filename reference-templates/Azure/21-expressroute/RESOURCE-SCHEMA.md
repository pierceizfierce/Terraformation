# azurerm_express_route_circuit: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `allow_classic_operations` | `"bool"` | optional | See provider docs |
| `authorization_key` | `"string"` | optional, sensitive | See provider docs |
| `bandwidth_in_gbps` | `"number"` | optional | See provider docs |
| `bandwidth_in_mbps` | `"number"` | optional | See provider docs |
| `express_route_port_id` | `"string"` | optional | See provider docs |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `location` | `"string"` | required | See provider docs |
| `name` | `"string"` | required | See provider docs |
| `peering_location` | `"string"` | optional | See provider docs |
| `rate_limiting_enabled` | `"bool"` | optional | See provider docs |
| `resource_group_name` | `"string"` | required | See provider docs |
| `service_key` | `"string"` | computed-only, sensitive | See provider docs |
| `service_provider_name` | `"string"` | optional | See provider docs |
| `service_provider_provisioning_state` | `"string"` | computed-only | See provider docs |
| `tags` | `["map","string"]` | optional | See provider docs |
| `sku` | nested block | list; min=1; max=1 | Consult provider docs for interactions |
| `sku.family` | `"string"` | required | See provider docs |
| `sku.tier` | `"string"` | required | See provider docs |
| `timeouts` | nested block | single; min=0; max=unspecified | Consult provider docs for interactions |
| `timeouts.create` | `"string"` | optional | See provider docs |
| `timeouts.delete` | `"string"` | optional | See provider docs |
| `timeouts.read` | `"string"` | optional | See provider docs |
| `timeouts.update` | `"string"` | optional | See provider docs |
