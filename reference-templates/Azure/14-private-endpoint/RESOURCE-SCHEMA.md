# azurerm_private_endpoint: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `custom_dns_configs` | `["list",["object",{"fqdn":"string","ip_addresses":["list","string"]}]]` | computed-only | See provider docs |
| `custom_network_interface_name` | `"string"` | optional | See provider docs |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `location` | `"string"` | required | See provider docs |
| `name` | `"string"` | required | See provider docs |
| `network_interface` | `["list",["object",{"id":"string","name":"string"}]]` | computed-only | See provider docs |
| `private_dns_zone_configs` | `["list",["object",{"id":"string","name":"string","private_dns_zone_id":"string","record_sets":["list",["object",{"fqdn":"string","ip_addresses":["list","string"],"name":"string","ttl":"number","type":"string"}]]}]]` | computed-only | See provider docs |
| `resource_group_name` | `"string"` | required | See provider docs |
| `subnet_id` | `"string"` | required | See provider docs |
| `tags` | `["map","string"]` | optional | See provider docs |
| `ip_configuration` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `ip_configuration.member_name` | `"string"` | optional, computed/defaultable | See provider docs |
| `ip_configuration.name` | `"string"` | required | See provider docs |
| `ip_configuration.private_ip_address` | `"string"` | required | See provider docs |
| `ip_configuration.subresource_name` | `"string"` | optional | See provider docs |
| `private_dns_zone_group` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `private_dns_zone_group.id` | `"string"` | computed-only | See provider docs |
| `private_dns_zone_group.name` | `"string"` | required | See provider docs |
| `private_dns_zone_group.private_dns_zone_ids` | `["list","string"]` | required | See provider docs |
| `private_service_connection` | nested block | list; min=1; max=1 | Consult provider docs for interactions |
| `private_service_connection.is_manual_connection` | `"bool"` | required | See provider docs |
| `private_service_connection.name` | `"string"` | required | See provider docs |
| `private_service_connection.private_connection_resource_alias` | `"string"` | optional | See provider docs |
| `private_service_connection.private_connection_resource_id` | `"string"` | optional | See provider docs |
| `private_service_connection.private_ip_address` | `"string"` | computed-only | See provider docs |
| `private_service_connection.request_message` | `"string"` | optional | See provider docs |
| `private_service_connection.subresource_names` | `["list","string"]` | optional | See provider docs |
| `timeouts` | nested block | single; min=0; max=unspecified | Consult provider docs for interactions |
| `timeouts.create` | `"string"` | optional | See provider docs |
| `timeouts.delete` | `"string"` | optional | See provider docs |
| `timeouts.read` | `"string"` | optional | See provider docs |
| `timeouts.update` | `"string"` | optional | See provider docs |
