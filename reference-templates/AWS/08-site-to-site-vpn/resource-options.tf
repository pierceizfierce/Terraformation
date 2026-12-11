# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# arn: "string" â€” computed-only.
# core_network_arn: "string" â€” computed-only.
# core_network_attachment_arn: "string" â€” computed-only.
# customer_gateway_configuration: "string" â€” computed-only, sensitive.
# customer_gateway_id: "string" â€” required.
# enable_acceleration: "bool" â€” optional, computed/defaultable.
# id: "string" â€” optional, computed/defaultable.
# local_ipv4_network_cidr: "string" â€” optional, computed/defaultable.
# local_ipv6_network_cidr: "string" â€” optional, computed/defaultable.
# outside_ip_address_type: "string" â€” optional, computed/defaultable.
# preshared_key_arn: "string" â€” computed-only.
# preshared_key_storage: "string" â€” optional, computed/defaultable.
# remote_ipv4_network_cidr: "string" â€” optional, computed/defaultable.
# remote_ipv6_network_cidr: "string" â€” optional, computed/defaultable.
# routes: ["set",["object",{"destination_cidr_block":"string","source":"string","state":"string"}]] â€” computed-only.
# static_routes_only: "bool" â€” optional, computed/defaultable.
# tags: ["map","string"] â€” optional.
# tags_all: ["map","string"] â€” optional, computed/defaultable.
# transit_gateway_attachment_id: "string" â€” computed-only.
# transit_gateway_id: "string" â€” optional.
# transport_transit_gateway_attachment_id: "string" â€” optional.
# tunnel1_address: "string" â€” computed-only.
# tunnel1_bgp_asn: "string" â€” computed-only.
# tunnel1_bgp_holdtime: "number" â€” computed-only.
# tunnel1_cgw_inside_address: "string" â€” computed-only.
# tunnel1_dpd_timeout_action: "string" â€” optional.
# tunnel1_dpd_timeout_seconds: "number" â€” optional.
# tunnel1_enable_tunnel_lifecycle_control: "bool" â€” optional.
# tunnel1_ike_versions: ["set","string"] â€” optional.
# tunnel1_inside_cidr: "string" â€” optional, computed/defaultable.
# tunnel1_inside_ipv6_cidr: "string" â€” optional, computed/defaultable.
# tunnel1_phase1_dh_group_numbers: ["set","number"] â€” optional.
# tunnel1_phase1_encryption_algorithms: ["set","string"] â€” optional.
# tunnel1_phase1_integrity_algorithms: ["set","string"] â€” optional.
# tunnel1_phase1_lifetime_seconds: "number" â€” optional.
# tunnel1_phase2_dh_group_numbers: ["set","number"] â€” optional.
# tunnel1_phase2_encryption_algorithms: ["set","string"] â€” optional.
# tunnel1_phase2_integrity_algorithms: ["set","string"] â€” optional.
# tunnel1_phase2_lifetime_seconds: "number" â€” optional.
# tunnel1_preshared_key: "string" â€” optional, computed/defaultable, sensitive.
# tunnel1_rekey_fuzz_percentage: "number" â€” optional.
# tunnel1_rekey_margin_time_seconds: "number" â€” optional.
# tunnel1_replay_window_size: "number" â€” optional.
# tunnel1_startup_action: "string" â€” optional.
# tunnel1_vgw_inside_address: "string" â€” computed-only.
# tunnel2_address: "string" â€” computed-only.
# tunnel2_bgp_asn: "string" â€” computed-only.
# tunnel2_bgp_holdtime: "number" â€” computed-only.
# tunnel2_cgw_inside_address: "string" â€” computed-only.
# tunnel2_dpd_timeout_action: "string" â€” optional.
# tunnel2_dpd_timeout_seconds: "number" â€” optional.
# tunnel2_enable_tunnel_lifecycle_control: "bool" â€” optional.
# tunnel2_ike_versions: ["set","string"] â€” optional.
# tunnel2_inside_cidr: "string" â€” optional, computed/defaultable.
# tunnel2_inside_ipv6_cidr: "string" â€” optional, computed/defaultable.
# tunnel2_phase1_dh_group_numbers: ["set","number"] â€” optional.
# tunnel2_phase1_encryption_algorithms: ["set","string"] â€” optional.
# tunnel2_phase1_integrity_algorithms: ["set","string"] â€” optional.
# tunnel2_phase1_lifetime_seconds: "number" â€” optional.
# tunnel2_phase2_dh_group_numbers: ["set","number"] â€” optional.
# tunnel2_phase2_encryption_algorithms: ["set","string"] â€” optional.
# tunnel2_phase2_integrity_algorithms: ["set","string"] â€” optional.
# tunnel2_phase2_lifetime_seconds: "number" â€” optional.
# tunnel2_preshared_key: "string" â€” optional, computed/defaultable, sensitive.
# tunnel2_rekey_fuzz_percentage: "number" â€” optional.
# tunnel2_rekey_margin_time_seconds: "number" â€” optional.
# tunnel2_replay_window_size: "number" â€” optional.
# tunnel2_startup_action: "string" â€” optional.
# tunnel2_vgw_inside_address: "string" â€” computed-only.
# tunnel_inside_ip_version: "string" â€” optional, computed/defaultable.
# type: "string" â€” required.
# vgw_telemetry: ["set",["object",{"accepted_route_count":"number","certificate_arn":"string","last_status_change":"string","outside_ip_address":"string","status":"string","status_message":"string"}]] â€” computed-only.
# vpn_gateway_id: "string" â€” optional.
# tunnel1_log_options { ... } â€” nested block (list; min=0; max=1)
# tunnel1_log_options.cloudwatch_log_options { ... } â€” nested block (list; min=0; max=1)
# tunnel1_log_options.cloudwatch_log_options.log_enabled: "bool" â€” optional.
# tunnel1_log_options.cloudwatch_log_options.log_group_arn: "string" â€” optional.
# tunnel1_log_options.cloudwatch_log_options.log_output_format: "string" â€” optional.
# tunnel2_log_options { ... } â€” nested block (list; min=0; max=1)
# tunnel2_log_options.cloudwatch_log_options { ... } â€” nested block (list; min=0; max=1)
# tunnel2_log_options.cloudwatch_log_options.log_enabled: "bool" â€” optional.
# tunnel2_log_options.cloudwatch_log_options.log_group_arn: "string" â€” optional.
# tunnel2_log_options.cloudwatch_log_options.log_output_format: "string" â€” optional.
