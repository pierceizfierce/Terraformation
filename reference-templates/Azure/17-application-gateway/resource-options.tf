# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# enable_http2: "bool" â€” optional, computed/defaultable, deprecated.
# fips_enabled: "bool" â€” optional.
# firewall_policy_id: "string" â€” optional.
# force_firewall_policy_association: "bool" â€” optional.
# http2_enabled: "bool" â€” optional, computed/defaultable.
# id: "string" â€” optional, computed/defaultable.
# location: "string" â€” required.
# name: "string" â€” required.
# private_endpoint_connection: ["set",["object",{"id":"string","name":"string"}]] â€” computed-only.
# resource_group_name: "string" â€” required.
# tags: ["map","string"] â€” optional.
# zones: ["set","string"] â€” optional.
# authentication_certificate { ... } â€” nested block (list; min=0; max=unspecified)
# authentication_certificate.data: "string" â€” required, sensitive.
# authentication_certificate.id: "string" â€” computed-only.
# authentication_certificate.name: "string" â€” required.
# autoscale_configuration { ... } â€” nested block (list; min=0; max=1)
# autoscale_configuration.max_capacity: "number" â€” optional.
# autoscale_configuration.min_capacity: "number" â€” required.
# backend { ... } â€” nested block (list; min=0; max=unspecified)
# backend.client_ip_preservation_enabled: "bool" â€” optional.
# backend.host_name: "string" â€” optional.
# backend.id: "string" â€” computed-only.
# backend.name: "string" â€” required.
# backend.port: "number" â€” required.
# backend.probe_id: "string" â€” computed-only.
# backend.probe_name: "string" â€” optional.
# backend.protocol: "string" â€” required.
# backend.timeout_in_seconds: "number" â€” optional.
# backend.trusted_root_certificate_names: ["list","string"] â€” optional.
# backend_address_pool { ... } â€” nested block (set; min=1; max=unspecified)
# backend_address_pool.fqdns: ["set","string"] â€” optional.
# backend_address_pool.id: "string" â€” computed-only.
# backend_address_pool.ip_addresses: ["set","string"] â€” optional.
# backend_address_pool.name: "string" â€” required.
# backend_http_settings { ... } â€” nested block (set; min=0; max=unspecified)
# backend_http_settings.affinity_cookie_name: "string" â€” optional.
# backend_http_settings.cookie_based_affinity: "string" â€” required.
# backend_http_settings.dedicated_backend_connection_enabled: "bool" â€” optional.
# backend_http_settings.host_name: "string" â€” optional.
# backend_http_settings.id: "string" â€” computed-only.
# backend_http_settings.name: "string" â€” required.
# backend_http_settings.path: "string" â€” optional.
# backend_http_settings.pick_host_name_from_backend_address: "bool" â€” optional.
# backend_http_settings.port: "number" â€” required.
# backend_http_settings.probe_id: "string" â€” computed-only.
# backend_http_settings.probe_name: "string" â€” optional.
# backend_http_settings.protocol: "string" â€” required.
# backend_http_settings.request_timeout: "number" â€” optional.
# backend_http_settings.trusted_root_certificate_names: ["list","string"] â€” optional.
# backend_http_settings.authentication_certificate { ... } â€” nested block (list; min=0; max=unspecified)
# backend_http_settings.authentication_certificate.id: "string" â€” computed-only.
# backend_http_settings.authentication_certificate.name: "string" â€” required.
# backend_http_settings.connection_draining { ... } â€” nested block (list; min=0; max=1)
# backend_http_settings.connection_draining.drain_timeout_sec: "number" â€” required.
# backend_http_settings.connection_draining.enabled: "bool" â€” required.
# custom_error_configuration { ... } â€” nested block (list; min=0; max=unspecified)
# custom_error_configuration.custom_error_page_url: "string" â€” required.
# custom_error_configuration.id: "string" â€” computed-only.
# custom_error_configuration.status_code: "string" â€” required.
# frontend_ip_configuration { ... } â€” nested block (list; min=1; max=unspecified)
# frontend_ip_configuration.id: "string" â€” computed-only.
# frontend_ip_configuration.name: "string" â€” required.
# frontend_ip_configuration.private_ip_address: "string" â€” optional, computed/defaultable.
# frontend_ip_configuration.private_ip_address_allocation: "string" â€” optional.
# frontend_ip_configuration.private_link_configuration_id: "string" â€” computed-only.
# frontend_ip_configuration.private_link_configuration_name: "string" â€” optional.
# frontend_ip_configuration.public_ip_address_id: "string" â€” optional.
# frontend_ip_configuration.subnet_id: "string" â€” optional.
# frontend_port { ... } â€” nested block (set; min=1; max=unspecified)
# frontend_port.id: "string" â€” computed-only.
# frontend_port.name: "string" â€” required.
# frontend_port.port: "number" â€” required.
# gateway_ip_configuration { ... } â€” nested block (list; min=1; max=2)
# gateway_ip_configuration.id: "string" â€” computed-only.
# gateway_ip_configuration.name: "string" â€” required.
# gateway_ip_configuration.subnet_id: "string" â€” required.
# global { ... } â€” nested block (list; min=0; max=1)
# global.request_buffering_enabled: "bool" â€” required.
# global.response_buffering_enabled: "bool" â€” required.
# http_listener { ... } â€” nested block (set; min=0; max=unspecified)
# http_listener.firewall_policy_id: "string" â€” optional.
# http_listener.frontend_ip_configuration_id: "string" â€” computed-only.
# http_listener.frontend_ip_configuration_name: "string" â€” required.
# http_listener.frontend_port_id: "string" â€” computed-only.
# http_listener.frontend_port_name: "string" â€” required.
# http_listener.host_name: "string" â€” optional.
# http_listener.host_names: ["set","string"] â€” optional.
# http_listener.id: "string" â€” computed-only.
# http_listener.name: "string" â€” required.
# http_listener.protocol: "string" â€” required.
# http_listener.require_sni: "bool" â€” optional.
# http_listener.ssl_certificate_id: "string" â€” computed-only.
# http_listener.ssl_certificate_name: "string" â€” optional.
# http_listener.ssl_profile_id: "string" â€” computed-only.
# http_listener.ssl_profile_name: "string" â€” optional.
# http_listener.custom_error_configuration { ... } â€” nested block (list; min=0; max=unspecified)
# http_listener.custom_error_configuration.custom_error_page_url: "string" â€” required.
# http_listener.custom_error_configuration.id: "string" â€” computed-only.
# http_listener.custom_error_configuration.status_code: "string" â€” required.
# identity { ... } â€” nested block (list; min=0; max=1)
# identity.identity_ids: ["set","string"] â€” optional.
# identity.principal_id: "string" â€” computed-only.
# identity.tenant_id: "string" â€” computed-only.
# identity.type: "string" â€” required.
# listener { ... } â€” nested block (set; min=0; max=unspecified)
# listener.frontend_ip_configuration_id: "string" â€” computed-only.
# listener.frontend_ip_configuration_name: "string" â€” required.
# listener.frontend_port_id: "string" â€” computed-only.
# listener.frontend_port_name: "string" â€” required.
# listener.host_names: ["set","string"] â€” optional.
# listener.id: "string" â€” computed-only.
# listener.name: "string" â€” required.
# listener.protocol: "string" â€” required.
# listener.ssl_certificate_id: "string" â€” computed-only.
# listener.ssl_certificate_name: "string" â€” optional.
# listener.ssl_profile_id: "string" â€” computed-only.
# listener.ssl_profile_name: "string" â€” optional.
# private_link_configuration { ... } â€” nested block (set; min=0; max=unspecified)
# private_link_configuration.id: "string" â€” computed-only.
# private_link_configuration.name: "string" â€” required.
# private_link_configuration.ip_configuration { ... } â€” nested block (list; min=1; max=unspecified)
# private_link_configuration.ip_configuration.name: "string" â€” required.
# private_link_configuration.ip_configuration.primary: "bool" â€” required.
# private_link_configuration.ip_configuration.private_ip_address: "string" â€” optional, computed/defaultable.
# private_link_configuration.ip_configuration.private_ip_address_allocation: "string" â€” required.
# private_link_configuration.ip_configuration.subnet_id: "string" â€” required.
# probe { ... } â€” nested block (set; min=0; max=unspecified)
# probe.host: "string" â€” optional.
# probe.id: "string" â€” computed-only.
# probe.interval: "number" â€” required.
# probe.minimum_servers: "number" â€” optional.
# probe.name: "string" â€” required.
# probe.path: "string" â€” optional.
# probe.pick_host_name_from_backend_http_settings: "bool" â€” optional.
# probe.port: "number" â€” optional.
# probe.protocol: "string" â€” required.
# probe.proxy_protocol_header_enabled: "bool" â€” optional.
# probe.timeout: "number" â€” required.
# probe.unhealthy_threshold: "number" â€” required.
# probe.match { ... } â€” nested block (list; min=0; max=1)
# probe.match.body: "string" â€” optional.
# probe.match.status_code: ["list","string"] â€” required.
# redirect_configuration { ... } â€” nested block (set; min=0; max=unspecified)
# redirect_configuration.id: "string" â€” computed-only.
# redirect_configuration.include_path: "bool" â€” optional.
# redirect_configuration.include_query_string: "bool" â€” optional.
# redirect_configuration.name: "string" â€” required.
# redirect_configuration.redirect_type: "string" â€” required.
# redirect_configuration.target_listener_id: "string" â€” computed-only.
# redirect_configuration.target_listener_name: "string" â€” optional.
# redirect_configuration.target_url: "string" â€” optional.
# request_routing_rule { ... } â€” nested block (set; min=0; max=unspecified)
# request_routing_rule.backend_address_pool_id: "string" â€” computed-only.
# request_routing_rule.backend_address_pool_name: "string" â€” optional.
# request_routing_rule.backend_http_settings_id: "string" â€” computed-only.
# request_routing_rule.backend_http_settings_name: "string" â€” optional.
# request_routing_rule.http_listener_id: "string" â€” computed-only.
# request_routing_rule.http_listener_name: "string" â€” required.
# request_routing_rule.id: "string" â€” computed-only.
# request_routing_rule.name: "string" â€” required.
# request_routing_rule.priority: "number" â€” optional.
# request_routing_rule.redirect_configuration_id: "string" â€” computed-only.
# request_routing_rule.redirect_configuration_name: "string" â€” optional.
# request_routing_rule.rewrite_rule_set_id: "string" â€” computed-only.
# request_routing_rule.rewrite_rule_set_name: "string" â€” optional.
# request_routing_rule.rule_type: "string" â€” required.
# request_routing_rule.url_path_map_id: "string" â€” computed-only.
# request_routing_rule.url_path_map_name: "string" â€” optional.
# rewrite_rule_set { ... } â€” nested block (list; min=0; max=unspecified)
# rewrite_rule_set.id: "string" â€” computed-only.
# rewrite_rule_set.name: "string" â€” required.
# rewrite_rule_set.rewrite_rule { ... } â€” nested block (list; min=0; max=unspecified)
# rewrite_rule_set.rewrite_rule.name: "string" â€” required.
# rewrite_rule_set.rewrite_rule.rule_sequence: "number" â€” required.
# rewrite_rule_set.rewrite_rule.condition { ... } â€” nested block (list; min=0; max=unspecified)
# rewrite_rule_set.rewrite_rule.condition.ignore_case: "bool" â€” optional.
# rewrite_rule_set.rewrite_rule.condition.negate: "bool" â€” optional.
# rewrite_rule_set.rewrite_rule.condition.pattern: "string" â€” required.
# rewrite_rule_set.rewrite_rule.condition.variable: "string" â€” required.
# rewrite_rule_set.rewrite_rule.request_header_configuration { ... } â€” nested block (list; min=0; max=unspecified)
# rewrite_rule_set.rewrite_rule.request_header_configuration.header_name: "string" â€” required.
# rewrite_rule_set.rewrite_rule.request_header_configuration.header_value: "string" â€” required.
# rewrite_rule_set.rewrite_rule.response_header_configuration { ... } â€” nested block (list; min=0; max=unspecified)
# rewrite_rule_set.rewrite_rule.response_header_configuration.header_name: "string" â€” required.
# rewrite_rule_set.rewrite_rule.response_header_configuration.header_value: "string" â€” required.
# rewrite_rule_set.rewrite_rule.url { ... } â€” nested block (list; min=0; max=1)
# rewrite_rule_set.rewrite_rule.url.components: "string" â€” optional.
# rewrite_rule_set.rewrite_rule.url.path: "string" â€” optional.
# rewrite_rule_set.rewrite_rule.url.query_string: "string" â€” optional.
# rewrite_rule_set.rewrite_rule.url.reroute: "bool" â€” optional.
# routing_rule { ... } â€” nested block (set; min=0; max=unspecified)
# routing_rule.backend_address_pool_id: "string" â€” computed-only.
# routing_rule.backend_address_pool_name: "string" â€” required.
# routing_rule.backend_id: "string" â€” computed-only.
# routing_rule.backend_name: "string" â€” required.
# routing_rule.id: "string" â€” computed-only.
# routing_rule.listener_id: "string" â€” computed-only.
# routing_rule.listener_name: "string" â€” required.
# routing_rule.name: "string" â€” required.
# routing_rule.priority: "number" â€” required.
# sku { ... } â€” nested block (list; min=1; max=1)
# sku.capacity: "number" â€” optional.
# sku.name: "string" â€” required.
# sku.tier: "string" â€” required.
# ssl_certificate { ... } â€” nested block (set; min=0; max=unspecified)
# ssl_certificate.data: "string" â€” optional, sensitive.
# ssl_certificate.id: "string" â€” computed-only.
# ssl_certificate.key_vault_secret_id: "string" â€” optional.
# ssl_certificate.name: "string" â€” required.
# ssl_certificate.password: "string" â€” optional, sensitive.
# ssl_certificate.public_cert_data: "string" â€” computed-only.
# ssl_policy { ... } â€” nested block (list; min=0; max=1)
# ssl_policy.cipher_suites: ["list","string"] â€” optional.
# ssl_policy.disabled_protocols: ["list","string"] â€” optional.
# ssl_policy.min_protocol_version: "string" â€” optional.
# ssl_policy.policy_name: "string" â€” optional.
# ssl_policy.policy_type: "string" â€” optional.
# ssl_profile { ... } â€” nested block (list; min=0; max=unspecified)
# ssl_profile.id: "string" â€” computed-only.
# ssl_profile.name: "string" â€” required.
# ssl_profile.trusted_client_certificate_names: ["list","string"] â€” optional.
# ssl_profile.verify_client_cert_issuer_dn: "bool" â€” optional, computed/defaultable, deprecated.
# ssl_profile.verify_client_certificate_issuer_dn: "bool" â€” optional, computed/defaultable.
# ssl_profile.verify_client_certificate_revocation: "string" â€” optional.
# ssl_profile.ssl_policy { ... } â€” nested block (list; min=0; max=1)
# ssl_profile.ssl_policy.cipher_suites: ["list","string"] â€” optional.
# ssl_profile.ssl_policy.disabled_protocols: ["list","string"] â€” optional.
# ssl_profile.ssl_policy.min_protocol_version: "string" â€” optional.
# ssl_profile.ssl_policy.policy_name: "string" â€” optional.
# ssl_profile.ssl_policy.policy_type: "string" â€” optional.
# timeouts { ... } â€” nested block (single; min=0; max=unspecified)
# timeouts.create: "string" â€” optional.
# timeouts.delete: "string" â€” optional.
# timeouts.read: "string" â€” optional.
# timeouts.update: "string" â€” optional.
# trusted_client_certificate { ... } â€” nested block (list; min=0; max=unspecified)
# trusted_client_certificate.data: "string" â€” required, sensitive.
# trusted_client_certificate.id: "string" â€” computed-only.
# trusted_client_certificate.name: "string" â€” required.
# trusted_root_certificate { ... } â€” nested block (list; min=0; max=unspecified)
# trusted_root_certificate.data: "string" â€” optional, sensitive.
# trusted_root_certificate.id: "string" â€” computed-only.
# trusted_root_certificate.key_vault_secret_id: "string" â€” optional.
# trusted_root_certificate.name: "string" â€” required.
# url_path_map { ... } â€” nested block (list; min=0; max=unspecified)
# url_path_map.default_backend_address_pool_id: "string" â€” computed-only.
# url_path_map.default_backend_address_pool_name: "string" â€” optional.
# url_path_map.default_backend_http_settings_id: "string" â€” computed-only.
# url_path_map.default_backend_http_settings_name: "string" â€” optional.
# url_path_map.default_redirect_configuration_id: "string" â€” computed-only.
# url_path_map.default_redirect_configuration_name: "string" â€” optional.
# url_path_map.default_rewrite_rule_set_id: "string" â€” computed-only.
# url_path_map.default_rewrite_rule_set_name: "string" â€” optional.
# url_path_map.id: "string" â€” computed-only.
# url_path_map.name: "string" â€” required.
# url_path_map.path_rule { ... } â€” nested block (list; min=1; max=unspecified)
# url_path_map.path_rule.backend_address_pool_id: "string" â€” computed-only.
# url_path_map.path_rule.backend_address_pool_name: "string" â€” optional.
# url_path_map.path_rule.backend_http_settings_id: "string" â€” computed-only.
# url_path_map.path_rule.backend_http_settings_name: "string" â€” optional.
# url_path_map.path_rule.firewall_policy_id: "string" â€” optional.
# url_path_map.path_rule.id: "string" â€” computed-only.
# url_path_map.path_rule.name: "string" â€” required.
# url_path_map.path_rule.paths: ["list","string"] â€” required.
# url_path_map.path_rule.redirect_configuration_id: "string" â€” computed-only.
# url_path_map.path_rule.redirect_configuration_name: "string" â€” optional.
# url_path_map.path_rule.rewrite_rule_set_id: "string" â€” computed-only.
# url_path_map.path_rule.rewrite_rule_set_name: "string" â€” optional.
# waf_configuration { ... } â€” nested block (list; min=0; max=1)
# waf_configuration.enabled: "bool" â€” required.
# waf_configuration.file_upload_limit_mb: "number" â€” optional.
# waf_configuration.firewall_mode: "string" â€” required.
# waf_configuration.max_request_body_size_kb: "number" â€” optional.
# waf_configuration.request_body_check: "bool" â€” optional.
# waf_configuration.rule_set_type: "string" â€” optional.
# waf_configuration.rule_set_version: "string" â€” required.
# waf_configuration.disabled_rule_group { ... } â€” nested block (list; min=0; max=unspecified)
# waf_configuration.disabled_rule_group.rule_group_name: "string" â€” required.
# waf_configuration.disabled_rule_group.rules: ["list","number"] â€” optional.
# waf_configuration.exclusion { ... } â€” nested block (list; min=0; max=unspecified)
# waf_configuration.exclusion.match_variable: "string" â€” required.
# waf_configuration.exclusion.selector: "string" â€” optional.
# waf_configuration.exclusion.selector_match_operator: "string" â€” optional.
