# azurerm_firewall: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `dns_proxy_enabled` | `"bool"` | optional, computed/defaultable | See provider docs |
| `dns_servers` | `["list","string"]` | optional | See provider docs |
| `firewall_policy_id` | `"string"` | optional | See provider docs |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `location` | `"string"` | required | See provider docs |
| `name` | `"string"` | required | See provider docs |
| `private_ip_ranges` | `["set","string"]` | optional | See provider docs |
| `resource_group_name` | `"string"` | required | See provider docs |
| `sku_name` | `"string"` | required | See provider docs |
| `sku_tier` | `"string"` | required | See provider docs |
| `tags` | `["map","string"]` | optional | See provider docs |
| `threat_intel_mode` | `"string"` | optional, computed/defaultable | See provider docs |
| `zones` | `["set","string"]` | optional | See provider docs |
| `ip_configuration` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `ip_configuration.name` | `"string"` | required | See provider docs |
| `ip_configuration.private_ip_address` | `"string"` | computed-only | See provider docs |
| `ip_configuration.public_ip_address_id` | `"string"` | optional | See provider docs |
| `ip_configuration.subnet_id` | `"string"` | optional | See provider docs |
| `management_ip_configuration` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `management_ip_configuration.name` | `"string"` | required | See provider docs |
| `management_ip_configuration.private_ip_address` | `"string"` | computed-only | See provider docs |
| `management_ip_configuration.public_ip_address_id` | `"string"` | required | See provider docs |
| `management_ip_configuration.subnet_id` | `"string"` | required | See provider docs |
| `timeouts` | nested block | single; min=0; max=unspecified | Consult provider docs for interactions |
| `timeouts.create` | `"string"` | optional | See provider docs |
| `timeouts.delete` | `"string"` | optional | See provider docs |
| `timeouts.read` | `"string"` | optional | See provider docs |
| `timeouts.update` | `"string"` | optional | See provider docs |
| `virtual_hub` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `virtual_hub.private_ip_address` | `"string"` | computed-only | See provider docs |
| `virtual_hub.public_ip_addresses` | `["list","string"]` | computed-only | See provider docs |
| `virtual_hub.public_ip_count` | `"number"` | optional | See provider docs |
| `virtual_hub.virtual_hub_id` | `"string"` | required | See provider docs |
