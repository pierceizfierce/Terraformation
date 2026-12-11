# azurerm_private_dns_zone: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `max_number_of_record_sets` | `"number"` | computed-only | See provider docs |
| `max_number_of_virtual_network_links` | `"number"` | computed-only | See provider docs |
| `max_number_of_virtual_network_links_with_registration` | `"number"` | computed-only | See provider docs |
| `name` | `"string"` | required | See provider docs |
| `number_of_record_sets` | `"number"` | computed-only | See provider docs |
| `resource_group_name` | `"string"` | required | See provider docs |
| `tags` | `["map","string"]` | optional | See provider docs |
| `soa_record` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `soa_record.email` | `"string"` | required | See provider docs |
| `soa_record.expire_time` | `"number"` | optional | See provider docs |
| `soa_record.fqdn` | `"string"` | computed-only | See provider docs |
| `soa_record.host_name` | `"string"` | computed-only | See provider docs |
| `soa_record.minimum_ttl` | `"number"` | optional | See provider docs |
| `soa_record.refresh_time` | `"number"` | optional | See provider docs |
| `soa_record.retry_time` | `"number"` | optional | See provider docs |
| `soa_record.serial_number` | `"number"` | computed-only | See provider docs |
| `soa_record.tags` | `["map","string"]` | optional | See provider docs |
| `soa_record.ttl` | `"number"` | optional | See provider docs |
| `timeouts` | nested block | single; min=0; max=unspecified | Consult provider docs for interactions |
| `timeouts.create` | `"string"` | optional | See provider docs |
| `timeouts.delete` | `"string"` | optional | See provider docs |
| `timeouts.read` | `"string"` | optional | See provider docs |
| `timeouts.update` | `"string"` | optional | See provider docs |
