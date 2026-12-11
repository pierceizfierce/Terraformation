# aws_subnet: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `arn` | `"string"` | computed-only | See provider docs |
| `assign_ipv6_address_on_creation` | `"bool"` | optional | See provider docs |
| `availability_zone` | `"string"` | optional, computed/defaultable | See provider docs |
| `availability_zone_id` | `"string"` | optional, computed/defaultable | See provider docs |
| `cidr_block` | `"string"` | optional | See provider docs |
| `customer_owned_ipv4_pool` | `"string"` | optional | See provider docs |
| `enable_dns64` | `"bool"` | optional | See provider docs |
| `enable_lni_at_device_index` | `"number"` | optional | See provider docs |
| `enable_resource_name_dns_a_record_on_launch` | `"bool"` | optional | See provider docs |
| `enable_resource_name_dns_aaaa_record_on_launch` | `"bool"` | optional | See provider docs |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `ipv6_cidr_block` | `"string"` | optional | See provider docs |
| `ipv6_cidr_block_association_id` | `"string"` | computed-only | See provider docs |
| `ipv6_native` | `"bool"` | optional | See provider docs |
| `map_customer_owned_ip_on_launch` | `"bool"` | optional | See provider docs |
| `map_public_ip_on_launch` | `"bool"` | optional | See provider docs |
| `outpost_arn` | `"string"` | optional | See provider docs |
| `owner_id` | `"string"` | computed-only | See provider docs |
| `private_dns_hostname_type_on_launch` | `"string"` | optional, computed/defaultable | See provider docs |
| `tags` | `["map","string"]` | optional | See provider docs |
| `tags_all` | `["map","string"]` | optional, computed/defaultable | See provider docs |
| `vpc_id` | `"string"` | required | See provider docs |
| `timeouts` | nested block | single; min=0; max=unspecified | Consult provider docs for interactions |
| `timeouts.create` | `"string"` | optional | See provider docs |
| `timeouts.delete` | `"string"` | optional | See provider docs |
