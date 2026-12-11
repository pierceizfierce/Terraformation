# aws_vpc_endpoint: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `arn` | `"string"` | computed-only | See provider docs |
| `auto_accept` | `"bool"` | optional | See provider docs |
| `cidr_blocks` | `["list","string"]` | computed-only | See provider docs |
| `dns_entry` | `["list",["object",{"dns_name":"string","hosted_zone_id":"string"}]]` | computed-only | See provider docs |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `ip_address_type` | `"string"` | optional, computed/defaultable | See provider docs |
| `network_interface_ids` | `["set","string"]` | computed-only | See provider docs |
| `owner_id` | `"string"` | computed-only | See provider docs |
| `policy` | `"string"` | optional, computed/defaultable | See provider docs |
| `prefix_list_id` | `"string"` | computed-only | See provider docs |
| `private_dns_enabled` | `"bool"` | optional, computed/defaultable | See provider docs |
| `requester_managed` | `"bool"` | computed-only | See provider docs |
| `resource_configuration_arn` | `"string"` | optional | See provider docs |
| `route_table_ids` | `["set","string"]` | optional, computed/defaultable | See provider docs |
| `security_group_ids` | `["set","string"]` | optional, computed/defaultable | See provider docs |
| `service_name` | `"string"` | optional | See provider docs |
| `service_network_arn` | `"string"` | optional | See provider docs |
| `service_region` | `"string"` | optional, computed/defaultable | See provider docs |
| `state` | `"string"` | computed-only | See provider docs |
| `subnet_ids` | `["set","string"]` | optional, computed/defaultable | See provider docs |
| `tags` | `["map","string"]` | optional | See provider docs |
| `tags_all` | `["map","string"]` | optional, computed/defaultable | See provider docs |
| `vpc_endpoint_type` | `"string"` | optional | See provider docs |
| `vpc_id` | `"string"` | required | See provider docs |
| `dns_options` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `dns_options.dns_record_ip_type` | `"string"` | optional, computed/defaultable | See provider docs |
| `dns_options.private_dns_only_for_inbound_resolver_endpoint` | `"bool"` | optional | See provider docs |
| `subnet_configuration` | nested block | set; min=0; max=unspecified | Consult provider docs for interactions |
| `subnet_configuration.ipv4` | `"string"` | optional | See provider docs |
| `subnet_configuration.ipv6` | `"string"` | optional | See provider docs |
| `subnet_configuration.subnet_id` | `"string"` | optional | See provider docs |
| `timeouts` | nested block | single; min=0; max=unspecified | Consult provider docs for interactions |
| `timeouts.create` | `"string"` | optional | See provider docs |
| `timeouts.delete` | `"string"` | optional | See provider docs |
| `timeouts.update` | `"string"` | optional | See provider docs |
