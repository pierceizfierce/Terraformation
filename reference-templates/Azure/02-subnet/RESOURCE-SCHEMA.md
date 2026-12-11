# azurerm_subnet: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `address_prefixes` | `["list","string"]` | optional | See provider docs |
| `default_outbound_access_enabled` | `"bool"` | optional | See provider docs |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `name` | `"string"` | required | See provider docs |
| `private_endpoint_network_policies` | `"string"` | optional | See provider docs |
| `private_link_service_network_policies_enabled` | `"bool"` | optional | See provider docs |
| `resource_group_name` | `"string"` | required | See provider docs |
| `service_endpoint_policy_ids` | `["set","string"]` | optional | See provider docs |
| `service_endpoints` | `["set","string"]` | optional | See provider docs |
| `sharing_scope` | `"string"` | optional | See provider docs |
| `virtual_network_name` | `"string"` | required | See provider docs |
| `delegation` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `delegation.name` | `"string"` | required | See provider docs |
| `delegation.service_delegation` | nested block | list; min=1; max=1 | Consult provider docs for interactions |
| `delegation.service_delegation.actions` | `["set","string"]` | optional | See provider docs |
| `delegation.service_delegation.name` | `"string"` | required | See provider docs |
| `ip_address_pool` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `ip_address_pool.allocated_ip_address_prefixes` | `["list","string"]` | computed-only | See provider docs |
| `ip_address_pool.id` | `"string"` | required | See provider docs |
| `ip_address_pool.number_of_ip_addresses` | `"string"` | required | See provider docs |
| `timeouts` | nested block | single; min=0; max=unspecified | Consult provider docs for interactions |
| `timeouts.create` | `"string"` | optional | See provider docs |
| `timeouts.delete` | `"string"` | optional | See provider docs |
| `timeouts.read` | `"string"` | optional | See provider docs |
| `timeouts.update` | `"string"` | optional | See provider docs |
