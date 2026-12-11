# aws_vpc: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `arn` | `"string"` | computed-only | See provider docs |
| `assign_generated_ipv6_cidr_block` | `"bool"` | optional | See provider docs |
| `cidr_block` | `"string"` | optional, computed/defaultable | See provider docs |
| `default_network_acl_id` | `"string"` | computed-only | See provider docs |
| `default_route_table_id` | `"string"` | computed-only | See provider docs |
| `default_security_group_id` | `"string"` | computed-only | See provider docs |
| `dhcp_options_id` | `"string"` | computed-only | See provider docs |
| `enable_dns_hostnames` | `"bool"` | optional, computed/defaultable | See provider docs |
| `enable_dns_support` | `"bool"` | optional | See provider docs |
| `enable_network_address_usage_metrics` | `"bool"` | optional, computed/defaultable | See provider docs |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `instance_tenancy` | `"string"` | optional | See provider docs |
| `ipv4_ipam_pool_id` | `"string"` | optional | See provider docs |
| `ipv4_netmask_length` | `"number"` | optional | See provider docs |
| `ipv6_association_id` | `"string"` | computed-only | See provider docs |
| `ipv6_cidr_block` | `"string"` | optional, computed/defaultable | See provider docs |
| `ipv6_cidr_block_network_border_group` | `"string"` | optional, computed/defaultable | See provider docs |
| `ipv6_ipam_pool_id` | `"string"` | optional | See provider docs |
| `ipv6_netmask_length` | `"number"` | optional | See provider docs |
| `main_route_table_id` | `"string"` | computed-only | See provider docs |
| `owner_id` | `"string"` | computed-only | See provider docs |
| `tags` | `["map","string"]` | optional | See provider docs |
| `tags_all` | `["map","string"]` | optional, computed/defaultable | See provider docs |
