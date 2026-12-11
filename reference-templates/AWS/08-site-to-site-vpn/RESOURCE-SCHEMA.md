# aws_vpn_connection: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `arn` | `"string"` | computed-only | See provider docs |
| `core_network_arn` | `"string"` | computed-only | See provider docs |
| `core_network_attachment_arn` | `"string"` | computed-only | See provider docs |
| `customer_gateway_configuration` | `"string"` | computed-only, sensitive | See provider docs |
| `customer_gateway_id` | `"string"` | required | See provider docs |
| `enable_acceleration` | `"bool"` | optional, computed/defaultable | See provider docs |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `local_ipv4_network_cidr` | `"string"` | optional, computed/defaultable | See provider docs |
| `local_ipv6_network_cidr` | `"string"` | optional, computed/defaultable | See provider docs |
| `outside_ip_address_type` | `"string"` | optional, computed/defaultable | See provider docs |
| `preshared_key_arn` | `"string"` | computed-only | See provider docs |
| `preshared_key_storage` | `"string"` | optional, computed/defaultable | See provider docs |
| `remote_ipv4_network_cidr` | `"string"` | optional, computed/defaultable | See provider docs |
| `remote_ipv6_network_cidr` | `"string"` | optional, computed/defaultable | See provider docs |
| `routes` | `["set",["object",{"destination_cidr_block":"string","source":"string","state":"string"}]]` | computed-only | See provider docs |
| `static_routes_only` | `"bool"` | optional, computed/defaultable | See provider docs |
| `tags` | `["map","string"]` | optional | See provider docs |
| `tags_all` | `["map","string"]` | optional, computed/defaultable | See provider docs |
| `transit_gateway_attachment_id` | `"string"` | computed-only | See provider docs |
| `transit_gateway_id` | `"string"` | optional | See provider docs |
| `transport_transit_gateway_attachment_id` | `"string"` | optional | See provider docs |
| `tunnel1_address` | `"string"` | computed-only | See provider docs |
| `tunnel1_bgp_asn` | `"string"` | computed-only | See provider docs |
| `tunnel1_bgp_holdtime` | `"number"` | computed-only | See provider docs |
| `tunnel1_cgw_inside_address` | `"string"` | computed-only | See provider docs |
| `tunnel1_dpd_timeout_action` | `"string"` | optional | See provider docs |
| `tunnel1_dpd_timeout_seconds` | `"number"` | optional | See provider docs |
| `tunnel1_enable_tunnel_lifecycle_control` | `"bool"` | optional | See provider docs |
| `tunnel1_ike_versions` | `["set","string"]` | optional | See provider docs |
| `tunnel1_inside_cidr` | `"string"` | optional, computed/defaultable | See provider docs |
| `tunnel1_inside_ipv6_cidr` | `"string"` | optional, computed/defaultable | See provider docs |
| `tunnel1_phase1_dh_group_numbers` | `["set","number"]` | optional | See provider docs |
| `tunnel1_phase1_encryption_algorithms` | `["set","string"]` | optional | See provider docs |
| `tunnel1_phase1_integrity_algorithms` | `["set","string"]` | optional | See provider docs |
| `tunnel1_phase1_lifetime_seconds` | `"number"` | optional | See provider docs |
| `tunnel1_phase2_dh_group_numbers` | `["set","number"]` | optional | See provider docs |
| `tunnel1_phase2_encryption_algorithms` | `["set","string"]` | optional | See provider docs |
| `tunnel1_phase2_integrity_algorithms` | `["set","string"]` | optional | See provider docs |
| `tunnel1_phase2_lifetime_seconds` | `"number"` | optional | See provider docs |
| `tunnel1_preshared_key` | `"string"` | optional, computed/defaultable, sensitive | See provider docs |
| `tunnel1_rekey_fuzz_percentage` | `"number"` | optional | See provider docs |
| `tunnel1_rekey_margin_time_seconds` | `"number"` | optional | See provider docs |
| `tunnel1_replay_window_size` | `"number"` | optional | See provider docs |
| `tunnel1_startup_action` | `"string"` | optional | See provider docs |
| `tunnel1_vgw_inside_address` | `"string"` | computed-only | See provider docs |
| `tunnel2_address` | `"string"` | computed-only | See provider docs |
| `tunnel2_bgp_asn` | `"string"` | computed-only | See provider docs |
| `tunnel2_bgp_holdtime` | `"number"` | computed-only | See provider docs |
| `tunnel2_cgw_inside_address` | `"string"` | computed-only | See provider docs |
| `tunnel2_dpd_timeout_action` | `"string"` | optional | See provider docs |
| `tunnel2_dpd_timeout_seconds` | `"number"` | optional | See provider docs |
| `tunnel2_enable_tunnel_lifecycle_control` | `"bool"` | optional | See provider docs |
| `tunnel2_ike_versions` | `["set","string"]` | optional | See provider docs |
| `tunnel2_inside_cidr` | `"string"` | optional, computed/defaultable | See provider docs |
| `tunnel2_inside_ipv6_cidr` | `"string"` | optional, computed/defaultable | See provider docs |
| `tunnel2_phase1_dh_group_numbers` | `["set","number"]` | optional | See provider docs |
| `tunnel2_phase1_encryption_algorithms` | `["set","string"]` | optional | See provider docs |
| `tunnel2_phase1_integrity_algorithms` | `["set","string"]` | optional | See provider docs |
| `tunnel2_phase1_lifetime_seconds` | `"number"` | optional | See provider docs |
| `tunnel2_phase2_dh_group_numbers` | `["set","number"]` | optional | See provider docs |
| `tunnel2_phase2_encryption_algorithms` | `["set","string"]` | optional | See provider docs |
| `tunnel2_phase2_integrity_algorithms` | `["set","string"]` | optional | See provider docs |
| `tunnel2_phase2_lifetime_seconds` | `"number"` | optional | See provider docs |
| `tunnel2_preshared_key` | `"string"` | optional, computed/defaultable, sensitive | See provider docs |
| `tunnel2_rekey_fuzz_percentage` | `"number"` | optional | See provider docs |
| `tunnel2_rekey_margin_time_seconds` | `"number"` | optional | See provider docs |
| `tunnel2_replay_window_size` | `"number"` | optional | See provider docs |
| `tunnel2_startup_action` | `"string"` | optional | See provider docs |
| `tunnel2_vgw_inside_address` | `"string"` | computed-only | See provider docs |
| `tunnel_inside_ip_version` | `"string"` | optional, computed/defaultable | See provider docs |
| `type` | `"string"` | required | See provider docs |
| `vgw_telemetry` | `["set",["object",{"accepted_route_count":"number","certificate_arn":"string","last_status_change":"string","outside_ip_address":"string","status":"string","status_message":"string"}]]` | computed-only | See provider docs |
| `vpn_gateway_id` | `"string"` | optional | See provider docs |
| `tunnel1_log_options` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `tunnel1_log_options.cloudwatch_log_options` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `tunnel1_log_options.cloudwatch_log_options.log_enabled` | `"bool"` | optional | See provider docs |
| `tunnel1_log_options.cloudwatch_log_options.log_group_arn` | `"string"` | optional | See provider docs |
| `tunnel1_log_options.cloudwatch_log_options.log_output_format` | `"string"` | optional | See provider docs |
| `tunnel2_log_options` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `tunnel2_log_options.cloudwatch_log_options` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `tunnel2_log_options.cloudwatch_log_options.log_enabled` | `"bool"` | optional | See provider docs |
| `tunnel2_log_options.cloudwatch_log_options.log_group_arn` | `"string"` | optional | See provider docs |
| `tunnel2_log_options.cloudwatch_log_options.log_output_format` | `"string"` | optional | See provider docs |
