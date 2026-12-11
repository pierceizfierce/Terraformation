# aws_lb: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `arn` | `"string"` | computed-only | See provider docs |
| `arn_suffix` | `"string"` | computed-only | See provider docs |
| `client_keep_alive` | `"number"` | optional | See provider docs |
| `customer_owned_ipv4_pool` | `"string"` | optional | See provider docs |
| `desync_mitigation_mode` | `"string"` | optional | See provider docs |
| `dns_name` | `"string"` | computed-only | See provider docs |
| `dns_record_client_routing_policy` | `"string"` | optional | See provider docs |
| `drop_invalid_header_fields` | `"bool"` | optional | See provider docs |
| `enable_cross_zone_load_balancing` | `"bool"` | optional | See provider docs |
| `enable_deletion_protection` | `"bool"` | optional | See provider docs |
| `enable_http2` | `"bool"` | optional | See provider docs |
| `enable_tls_version_and_cipher_suite_headers` | `"bool"` | optional | See provider docs |
| `enable_waf_fail_open` | `"bool"` | optional | See provider docs |
| `enable_xff_client_port` | `"bool"` | optional | See provider docs |
| `enable_zonal_shift` | `"bool"` | optional | See provider docs |
| `enforce_security_group_inbound_rules_on_private_link_traffic` | `"string"` | optional, computed/defaultable | See provider docs |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `idle_timeout` | `"number"` | optional | See provider docs |
| `internal` | `"bool"` | optional, computed/defaultable | See provider docs |
| `ip_address_type` | `"string"` | optional, computed/defaultable | See provider docs |
| `load_balancer_type` | `"string"` | optional | See provider docs |
| `name` | `"string"` | optional, computed/defaultable | See provider docs |
| `name_prefix` | `"string"` | optional, computed/defaultable | See provider docs |
| `preserve_host_header` | `"bool"` | optional | See provider docs |
| `security_groups` | `["set","string"]` | optional, computed/defaultable | See provider docs |
| `subnets` | `["set","string"]` | optional, computed/defaultable | See provider docs |
| `tags` | `["map","string"]` | optional | See provider docs |
| `tags_all` | `["map","string"]` | optional, computed/defaultable | See provider docs |
| `vpc_id` | `"string"` | computed-only | See provider docs |
| `xff_header_processing_mode` | `"string"` | optional | See provider docs |
| `zone_id` | `"string"` | computed-only | See provider docs |
| `access_logs` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `access_logs.bucket` | `"string"` | required | See provider docs |
| `access_logs.enabled` | `"bool"` | optional | See provider docs |
| `access_logs.prefix` | `"string"` | optional | See provider docs |
| `connection_logs` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `connection_logs.bucket` | `"string"` | required | See provider docs |
| `connection_logs.enabled` | `"bool"` | optional | See provider docs |
| `connection_logs.prefix` | `"string"` | optional | See provider docs |
| `ipam_pools` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `ipam_pools.ipv4_ipam_pool_id` | `"string"` | required | See provider docs |
| `minimum_load_balancer_capacity` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `minimum_load_balancer_capacity.capacity_units` | `"number"` | required | See provider docs |
| `subnet_mapping` | nested block | set; min=0; max=unspecified | Consult provider docs for interactions |
| `subnet_mapping.allocation_id` | `"string"` | optional | See provider docs |
| `subnet_mapping.ipv6_address` | `"string"` | optional | See provider docs |
| `subnet_mapping.outpost_id` | `"string"` | computed-only | See provider docs |
| `subnet_mapping.private_ipv4_address` | `"string"` | optional | See provider docs |
| `subnet_mapping.subnet_id` | `"string"` | required | See provider docs |
| `timeouts` | nested block | single; min=0; max=unspecified | Consult provider docs for interactions |
| `timeouts.create` | `"string"` | optional | See provider docs |
| `timeouts.delete` | `"string"` | optional | See provider docs |
| `timeouts.update` | `"string"` | optional | See provider docs |
