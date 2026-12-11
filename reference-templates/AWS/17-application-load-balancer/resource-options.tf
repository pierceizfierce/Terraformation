# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# arn: "string" â€” computed-only.
# arn_suffix: "string" â€” computed-only.
# client_keep_alive: "number" â€” optional.
# customer_owned_ipv4_pool: "string" â€” optional.
# desync_mitigation_mode: "string" â€” optional.
# dns_name: "string" â€” computed-only.
# dns_record_client_routing_policy: "string" â€” optional.
# drop_invalid_header_fields: "bool" â€” optional.
# enable_cross_zone_load_balancing: "bool" â€” optional.
# enable_deletion_protection: "bool" â€” optional.
# enable_http2: "bool" â€” optional.
# enable_tls_version_and_cipher_suite_headers: "bool" â€” optional.
# enable_waf_fail_open: "bool" â€” optional.
# enable_xff_client_port: "bool" â€” optional.
# enable_zonal_shift: "bool" â€” optional.
# enforce_security_group_inbound_rules_on_private_link_traffic: "string" â€” optional, computed/defaultable.
# id: "string" â€” optional, computed/defaultable.
# idle_timeout: "number" â€” optional.
# internal: "bool" â€” optional, computed/defaultable.
# ip_address_type: "string" â€” optional, computed/defaultable.
# load_balancer_type: "string" â€” optional.
# name: "string" â€” optional, computed/defaultable.
# name_prefix: "string" â€” optional, computed/defaultable.
# preserve_host_header: "bool" â€” optional.
# security_groups: ["set","string"] â€” optional, computed/defaultable.
# subnets: ["set","string"] â€” optional, computed/defaultable.
# tags: ["map","string"] â€” optional.
# tags_all: ["map","string"] â€” optional, computed/defaultable.
# vpc_id: "string" â€” computed-only.
# xff_header_processing_mode: "string" â€” optional.
# zone_id: "string" â€” computed-only.
# access_logs { ... } â€” nested block (list; min=0; max=1)
# access_logs.bucket: "string" â€” required.
# access_logs.enabled: "bool" â€” optional.
# access_logs.prefix: "string" â€” optional.
# connection_logs { ... } â€” nested block (list; min=0; max=1)
# connection_logs.bucket: "string" â€” required.
# connection_logs.enabled: "bool" â€” optional.
# connection_logs.prefix: "string" â€” optional.
# ipam_pools { ... } â€” nested block (list; min=0; max=1)
# ipam_pools.ipv4_ipam_pool_id: "string" â€” required.
# minimum_load_balancer_capacity { ... } â€” nested block (list; min=0; max=1)
# minimum_load_balancer_capacity.capacity_units: "number" â€” required.
# subnet_mapping { ... } â€” nested block (set; min=0; max=unspecified)
# subnet_mapping.allocation_id: "string" â€” optional.
# subnet_mapping.ipv6_address: "string" â€” optional.
# subnet_mapping.outpost_id: "string" â€” computed-only.
# subnet_mapping.private_ipv4_address: "string" â€” optional.
# subnet_mapping.subnet_id: "string" â€” required.
# timeouts { ... } â€” nested block (single; min=0; max=unspecified)
# timeouts.create: "string" â€” optional.
# timeouts.delete: "string" â€” optional.
# timeouts.update: "string" â€” optional.
