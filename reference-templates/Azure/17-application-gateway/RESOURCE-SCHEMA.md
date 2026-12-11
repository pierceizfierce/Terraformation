# azurerm_application_gateway: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `enable_http2` | `"bool"` | optional, computed/defaultable, deprecated | See provider docs |
| `fips_enabled` | `"bool"` | optional | See provider docs |
| `firewall_policy_id` | `"string"` | optional | See provider docs |
| `force_firewall_policy_association` | `"bool"` | optional | See provider docs |
| `http2_enabled` | `"bool"` | optional, computed/defaultable | See provider docs |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `location` | `"string"` | required | See provider docs |
| `name` | `"string"` | required | See provider docs |
| `private_endpoint_connection` | `["set",["object",{"id":"string","name":"string"}]]` | computed-only | See provider docs |
| `resource_group_name` | `"string"` | required | See provider docs |
| `tags` | `["map","string"]` | optional | See provider docs |
| `zones` | `["set","string"]` | optional | See provider docs |
| `authentication_certificate` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `authentication_certificate.data` | `"string"` | required, sensitive | See provider docs |
| `authentication_certificate.id` | `"string"` | computed-only | See provider docs |
| `authentication_certificate.name` | `"string"` | required | See provider docs |
| `autoscale_configuration` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `autoscale_configuration.max_capacity` | `"number"` | optional | See provider docs |
| `autoscale_configuration.min_capacity` | `"number"` | required | See provider docs |
| `backend` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `backend.client_ip_preservation_enabled` | `"bool"` | optional | See provider docs |
| `backend.host_name` | `"string"` | optional | See provider docs |
| `backend.id` | `"string"` | computed-only | See provider docs |
| `backend.name` | `"string"` | required | See provider docs |
| `backend.port` | `"number"` | required | See provider docs |
| `backend.probe_id` | `"string"` | computed-only | See provider docs |
| `backend.probe_name` | `"string"` | optional | See provider docs |
| `backend.protocol` | `"string"` | required | See provider docs |
| `backend.timeout_in_seconds` | `"number"` | optional | See provider docs |
| `backend.trusted_root_certificate_names` | `["list","string"]` | optional | See provider docs |
| `backend_address_pool` | nested block | set; min=1; max=unspecified | Consult provider docs for interactions |
| `backend_address_pool.fqdns` | `["set","string"]` | optional | See provider docs |
| `backend_address_pool.id` | `"string"` | computed-only | See provider docs |
| `backend_address_pool.ip_addresses` | `["set","string"]` | optional | See provider docs |
| `backend_address_pool.name` | `"string"` | required | See provider docs |
| `backend_http_settings` | nested block | set; min=0; max=unspecified | Consult provider docs for interactions |
| `backend_http_settings.affinity_cookie_name` | `"string"` | optional | See provider docs |
| `backend_http_settings.cookie_based_affinity` | `"string"` | required | See provider docs |
| `backend_http_settings.dedicated_backend_connection_enabled` | `"bool"` | optional | See provider docs |
| `backend_http_settings.host_name` | `"string"` | optional | See provider docs |
| `backend_http_settings.id` | `"string"` | computed-only | See provider docs |
| `backend_http_settings.name` | `"string"` | required | See provider docs |
| `backend_http_settings.path` | `"string"` | optional | See provider docs |
| `backend_http_settings.pick_host_name_from_backend_address` | `"bool"` | optional | See provider docs |
| `backend_http_settings.port` | `"number"` | required | See provider docs |
| `backend_http_settings.probe_id` | `"string"` | computed-only | See provider docs |
| `backend_http_settings.probe_name` | `"string"` | optional | See provider docs |
| `backend_http_settings.protocol` | `"string"` | required | See provider docs |
| `backend_http_settings.request_timeout` | `"number"` | optional | See provider docs |
| `backend_http_settings.trusted_root_certificate_names` | `["list","string"]` | optional | See provider docs |
| `backend_http_settings.authentication_certificate` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `backend_http_settings.authentication_certificate.id` | `"string"` | computed-only | See provider docs |
| `backend_http_settings.authentication_certificate.name` | `"string"` | required | See provider docs |
| `backend_http_settings.connection_draining` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `backend_http_settings.connection_draining.drain_timeout_sec` | `"number"` | required | See provider docs |
| `backend_http_settings.connection_draining.enabled` | `"bool"` | required | See provider docs |
| `custom_error_configuration` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `custom_error_configuration.custom_error_page_url` | `"string"` | required | See provider docs |
| `custom_error_configuration.id` | `"string"` | computed-only | See provider docs |
| `custom_error_configuration.status_code` | `"string"` | required | See provider docs |
| `frontend_ip_configuration` | nested block | list; min=1; max=unspecified | Consult provider docs for interactions |
| `frontend_ip_configuration.id` | `"string"` | computed-only | See provider docs |
| `frontend_ip_configuration.name` | `"string"` | required | See provider docs |
| `frontend_ip_configuration.private_ip_address` | `"string"` | optional, computed/defaultable | See provider docs |
| `frontend_ip_configuration.private_ip_address_allocation` | `"string"` | optional | See provider docs |
| `frontend_ip_configuration.private_link_configuration_id` | `"string"` | computed-only | See provider docs |
| `frontend_ip_configuration.private_link_configuration_name` | `"string"` | optional | See provider docs |
| `frontend_ip_configuration.public_ip_address_id` | `"string"` | optional | See provider docs |
| `frontend_ip_configuration.subnet_id` | `"string"` | optional | See provider docs |
| `frontend_port` | nested block | set; min=1; max=unspecified | Consult provider docs for interactions |
| `frontend_port.id` | `"string"` | computed-only | See provider docs |
| `frontend_port.name` | `"string"` | required | See provider docs |
| `frontend_port.port` | `"number"` | required | See provider docs |
| `gateway_ip_configuration` | nested block | list; min=1; max=2 | Consult provider docs for interactions |
| `gateway_ip_configuration.id` | `"string"` | computed-only | See provider docs |
| `gateway_ip_configuration.name` | `"string"` | required | See provider docs |
| `gateway_ip_configuration.subnet_id` | `"string"` | required | See provider docs |
| `global` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `global.request_buffering_enabled` | `"bool"` | required | See provider docs |
| `global.response_buffering_enabled` | `"bool"` | required | See provider docs |
| `http_listener` | nested block | set; min=0; max=unspecified | Consult provider docs for interactions |
| `http_listener.firewall_policy_id` | `"string"` | optional | See provider docs |
| `http_listener.frontend_ip_configuration_id` | `"string"` | computed-only | See provider docs |
| `http_listener.frontend_ip_configuration_name` | `"string"` | required | See provider docs |
| `http_listener.frontend_port_id` | `"string"` | computed-only | See provider docs |
| `http_listener.frontend_port_name` | `"string"` | required | See provider docs |
| `http_listener.host_name` | `"string"` | optional | See provider docs |
| `http_listener.host_names` | `["set","string"]` | optional | See provider docs |
| `http_listener.id` | `"string"` | computed-only | See provider docs |
| `http_listener.name` | `"string"` | required | See provider docs |
| `http_listener.protocol` | `"string"` | required | See provider docs |
| `http_listener.require_sni` | `"bool"` | optional | See provider docs |
| `http_listener.ssl_certificate_id` | `"string"` | computed-only | See provider docs |
| `http_listener.ssl_certificate_name` | `"string"` | optional | See provider docs |
| `http_listener.ssl_profile_id` | `"string"` | computed-only | See provider docs |
| `http_listener.ssl_profile_name` | `"string"` | optional | See provider docs |
| `http_listener.custom_error_configuration` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `http_listener.custom_error_configuration.custom_error_page_url` | `"string"` | required | See provider docs |
| `http_listener.custom_error_configuration.id` | `"string"` | computed-only | See provider docs |
| `http_listener.custom_error_configuration.status_code` | `"string"` | required | See provider docs |
| `identity` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `identity.identity_ids` | `["set","string"]` | optional | See provider docs |
| `identity.principal_id` | `"string"` | computed-only | See provider docs |
| `identity.tenant_id` | `"string"` | computed-only | See provider docs |
| `identity.type` | `"string"` | required | See provider docs |
| `listener` | nested block | set; min=0; max=unspecified | Consult provider docs for interactions |
| `listener.frontend_ip_configuration_id` | `"string"` | computed-only | See provider docs |
| `listener.frontend_ip_configuration_name` | `"string"` | required | See provider docs |
| `listener.frontend_port_id` | `"string"` | computed-only | See provider docs |
| `listener.frontend_port_name` | `"string"` | required | See provider docs |
| `listener.host_names` | `["set","string"]` | optional | See provider docs |
| `listener.id` | `"string"` | computed-only | See provider docs |
| `listener.name` | `"string"` | required | See provider docs |
| `listener.protocol` | `"string"` | required | See provider docs |
| `listener.ssl_certificate_id` | `"string"` | computed-only | See provider docs |
| `listener.ssl_certificate_name` | `"string"` | optional | See provider docs |
| `listener.ssl_profile_id` | `"string"` | computed-only | See provider docs |
| `listener.ssl_profile_name` | `"string"` | optional | See provider docs |
| `private_link_configuration` | nested block | set; min=0; max=unspecified | Consult provider docs for interactions |
| `private_link_configuration.id` | `"string"` | computed-only | See provider docs |
| `private_link_configuration.name` | `"string"` | required | See provider docs |
| `private_link_configuration.ip_configuration` | nested block | list; min=1; max=unspecified | Consult provider docs for interactions |
| `private_link_configuration.ip_configuration.name` | `"string"` | required | See provider docs |
| `private_link_configuration.ip_configuration.primary` | `"bool"` | required | See provider docs |
| `private_link_configuration.ip_configuration.private_ip_address` | `"string"` | optional, computed/defaultable | See provider docs |
| `private_link_configuration.ip_configuration.private_ip_address_allocation` | `"string"` | required | See provider docs |
| `private_link_configuration.ip_configuration.subnet_id` | `"string"` | required | See provider docs |
| `probe` | nested block | set; min=0; max=unspecified | Consult provider docs for interactions |
| `probe.host` | `"string"` | optional | See provider docs |
| `probe.id` | `"string"` | computed-only | See provider docs |
| `probe.interval` | `"number"` | required | See provider docs |
| `probe.minimum_servers` | `"number"` | optional | See provider docs |
| `probe.name` | `"string"` | required | See provider docs |
| `probe.path` | `"string"` | optional | See provider docs |
| `probe.pick_host_name_from_backend_http_settings` | `"bool"` | optional | See provider docs |
| `probe.port` | `"number"` | optional | See provider docs |
| `probe.protocol` | `"string"` | required | See provider docs |
| `probe.proxy_protocol_header_enabled` | `"bool"` | optional | See provider docs |
| `probe.timeout` | `"number"` | required | See provider docs |
| `probe.unhealthy_threshold` | `"number"` | required | See provider docs |
| `probe.match` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `probe.match.body` | `"string"` | optional | See provider docs |
| `probe.match.status_code` | `["list","string"]` | required | See provider docs |
| `redirect_configuration` | nested block | set; min=0; max=unspecified | Consult provider docs for interactions |
| `redirect_configuration.id` | `"string"` | computed-only | See provider docs |
| `redirect_configuration.include_path` | `"bool"` | optional | See provider docs |
| `redirect_configuration.include_query_string` | `"bool"` | optional | See provider docs |
| `redirect_configuration.name` | `"string"` | required | See provider docs |
| `redirect_configuration.redirect_type` | `"string"` | required | See provider docs |
| `redirect_configuration.target_listener_id` | `"string"` | computed-only | See provider docs |
| `redirect_configuration.target_listener_name` | `"string"` | optional | See provider docs |
| `redirect_configuration.target_url` | `"string"` | optional | See provider docs |
| `request_routing_rule` | nested block | set; min=0; max=unspecified | Consult provider docs for interactions |
| `request_routing_rule.backend_address_pool_id` | `"string"` | computed-only | See provider docs |
| `request_routing_rule.backend_address_pool_name` | `"string"` | optional | See provider docs |
| `request_routing_rule.backend_http_settings_id` | `"string"` | computed-only | See provider docs |
| `request_routing_rule.backend_http_settings_name` | `"string"` | optional | See provider docs |
| `request_routing_rule.http_listener_id` | `"string"` | computed-only | See provider docs |
| `request_routing_rule.http_listener_name` | `"string"` | required | See provider docs |
| `request_routing_rule.id` | `"string"` | computed-only | See provider docs |
| `request_routing_rule.name` | `"string"` | required | See provider docs |
| `request_routing_rule.priority` | `"number"` | optional | See provider docs |
| `request_routing_rule.redirect_configuration_id` | `"string"` | computed-only | See provider docs |
| `request_routing_rule.redirect_configuration_name` | `"string"` | optional | See provider docs |
| `request_routing_rule.rewrite_rule_set_id` | `"string"` | computed-only | See provider docs |
| `request_routing_rule.rewrite_rule_set_name` | `"string"` | optional | See provider docs |
| `request_routing_rule.rule_type` | `"string"` | required | See provider docs |
| `request_routing_rule.url_path_map_id` | `"string"` | computed-only | See provider docs |
| `request_routing_rule.url_path_map_name` | `"string"` | optional | See provider docs |
| `rewrite_rule_set` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `rewrite_rule_set.id` | `"string"` | computed-only | See provider docs |
| `rewrite_rule_set.name` | `"string"` | required | See provider docs |
| `rewrite_rule_set.rewrite_rule` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `rewrite_rule_set.rewrite_rule.name` | `"string"` | required | See provider docs |
| `rewrite_rule_set.rewrite_rule.rule_sequence` | `"number"` | required | See provider docs |
| `rewrite_rule_set.rewrite_rule.condition` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `rewrite_rule_set.rewrite_rule.condition.ignore_case` | `"bool"` | optional | See provider docs |
| `rewrite_rule_set.rewrite_rule.condition.negate` | `"bool"` | optional | See provider docs |
| `rewrite_rule_set.rewrite_rule.condition.pattern` | `"string"` | required | See provider docs |
| `rewrite_rule_set.rewrite_rule.condition.variable` | `"string"` | required | See provider docs |
| `rewrite_rule_set.rewrite_rule.request_header_configuration` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `rewrite_rule_set.rewrite_rule.request_header_configuration.header_name` | `"string"` | required | See provider docs |
| `rewrite_rule_set.rewrite_rule.request_header_configuration.header_value` | `"string"` | required | See provider docs |
| `rewrite_rule_set.rewrite_rule.response_header_configuration` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `rewrite_rule_set.rewrite_rule.response_header_configuration.header_name` | `"string"` | required | See provider docs |
| `rewrite_rule_set.rewrite_rule.response_header_configuration.header_value` | `"string"` | required | See provider docs |
| `rewrite_rule_set.rewrite_rule.url` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `rewrite_rule_set.rewrite_rule.url.components` | `"string"` | optional | See provider docs |
| `rewrite_rule_set.rewrite_rule.url.path` | `"string"` | optional | See provider docs |
| `rewrite_rule_set.rewrite_rule.url.query_string` | `"string"` | optional | See provider docs |
| `rewrite_rule_set.rewrite_rule.url.reroute` | `"bool"` | optional | See provider docs |
| `routing_rule` | nested block | set; min=0; max=unspecified | Consult provider docs for interactions |
| `routing_rule.backend_address_pool_id` | `"string"` | computed-only | See provider docs |
| `routing_rule.backend_address_pool_name` | `"string"` | required | See provider docs |
| `routing_rule.backend_id` | `"string"` | computed-only | See provider docs |
| `routing_rule.backend_name` | `"string"` | required | See provider docs |
| `routing_rule.id` | `"string"` | computed-only | See provider docs |
| `routing_rule.listener_id` | `"string"` | computed-only | See provider docs |
| `routing_rule.listener_name` | `"string"` | required | See provider docs |
| `routing_rule.name` | `"string"` | required | See provider docs |
| `routing_rule.priority` | `"number"` | required | See provider docs |
| `sku` | nested block | list; min=1; max=1 | Consult provider docs for interactions |
| `sku.capacity` | `"number"` | optional | See provider docs |
| `sku.name` | `"string"` | required | See provider docs |
| `sku.tier` | `"string"` | required | See provider docs |
| `ssl_certificate` | nested block | set; min=0; max=unspecified | Consult provider docs for interactions |
| `ssl_certificate.data` | `"string"` | optional, sensitive | See provider docs |
| `ssl_certificate.id` | `"string"` | computed-only | See provider docs |
| `ssl_certificate.key_vault_secret_id` | `"string"` | optional | See provider docs |
| `ssl_certificate.name` | `"string"` | required | See provider docs |
| `ssl_certificate.password` | `"string"` | optional, sensitive | See provider docs |
| `ssl_certificate.public_cert_data` | `"string"` | computed-only | See provider docs |
| `ssl_policy` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `ssl_policy.cipher_suites` | `["list","string"]` | optional | See provider docs |
| `ssl_policy.disabled_protocols` | `["list","string"]` | optional | See provider docs |
| `ssl_policy.min_protocol_version` | `"string"` | optional | See provider docs |
| `ssl_policy.policy_name` | `"string"` | optional | See provider docs |
| `ssl_policy.policy_type` | `"string"` | optional | See provider docs |
| `ssl_profile` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `ssl_profile.id` | `"string"` | computed-only | See provider docs |
| `ssl_profile.name` | `"string"` | required | See provider docs |
| `ssl_profile.trusted_client_certificate_names` | `["list","string"]` | optional | See provider docs |
| `ssl_profile.verify_client_cert_issuer_dn` | `"bool"` | optional, computed/defaultable, deprecated | See provider docs |
| `ssl_profile.verify_client_certificate_issuer_dn` | `"bool"` | optional, computed/defaultable | See provider docs |
| `ssl_profile.verify_client_certificate_revocation` | `"string"` | optional | See provider docs |
| `ssl_profile.ssl_policy` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `ssl_profile.ssl_policy.cipher_suites` | `["list","string"]` | optional | See provider docs |
| `ssl_profile.ssl_policy.disabled_protocols` | `["list","string"]` | optional | See provider docs |
| `ssl_profile.ssl_policy.min_protocol_version` | `"string"` | optional | See provider docs |
| `ssl_profile.ssl_policy.policy_name` | `"string"` | optional | See provider docs |
| `ssl_profile.ssl_policy.policy_type` | `"string"` | optional | See provider docs |
| `timeouts` | nested block | single; min=0; max=unspecified | Consult provider docs for interactions |
| `timeouts.create` | `"string"` | optional | See provider docs |
| `timeouts.delete` | `"string"` | optional | See provider docs |
| `timeouts.read` | `"string"` | optional | See provider docs |
| `timeouts.update` | `"string"` | optional | See provider docs |
| `trusted_client_certificate` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `trusted_client_certificate.data` | `"string"` | required, sensitive | See provider docs |
| `trusted_client_certificate.id` | `"string"` | computed-only | See provider docs |
| `trusted_client_certificate.name` | `"string"` | required | See provider docs |
| `trusted_root_certificate` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `trusted_root_certificate.data` | `"string"` | optional, sensitive | See provider docs |
| `trusted_root_certificate.id` | `"string"` | computed-only | See provider docs |
| `trusted_root_certificate.key_vault_secret_id` | `"string"` | optional | See provider docs |
| `trusted_root_certificate.name` | `"string"` | required | See provider docs |
| `url_path_map` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `url_path_map.default_backend_address_pool_id` | `"string"` | computed-only | See provider docs |
| `url_path_map.default_backend_address_pool_name` | `"string"` | optional | See provider docs |
| `url_path_map.default_backend_http_settings_id` | `"string"` | computed-only | See provider docs |
| `url_path_map.default_backend_http_settings_name` | `"string"` | optional | See provider docs |
| `url_path_map.default_redirect_configuration_id` | `"string"` | computed-only | See provider docs |
| `url_path_map.default_redirect_configuration_name` | `"string"` | optional | See provider docs |
| `url_path_map.default_rewrite_rule_set_id` | `"string"` | computed-only | See provider docs |
| `url_path_map.default_rewrite_rule_set_name` | `"string"` | optional | See provider docs |
| `url_path_map.id` | `"string"` | computed-only | See provider docs |
| `url_path_map.name` | `"string"` | required | See provider docs |
| `url_path_map.path_rule` | nested block | list; min=1; max=unspecified | Consult provider docs for interactions |
| `url_path_map.path_rule.backend_address_pool_id` | `"string"` | computed-only | See provider docs |
| `url_path_map.path_rule.backend_address_pool_name` | `"string"` | optional | See provider docs |
| `url_path_map.path_rule.backend_http_settings_id` | `"string"` | computed-only | See provider docs |
| `url_path_map.path_rule.backend_http_settings_name` | `"string"` | optional | See provider docs |
| `url_path_map.path_rule.firewall_policy_id` | `"string"` | optional | See provider docs |
| `url_path_map.path_rule.id` | `"string"` | computed-only | See provider docs |
| `url_path_map.path_rule.name` | `"string"` | required | See provider docs |
| `url_path_map.path_rule.paths` | `["list","string"]` | required | See provider docs |
| `url_path_map.path_rule.redirect_configuration_id` | `"string"` | computed-only | See provider docs |
| `url_path_map.path_rule.redirect_configuration_name` | `"string"` | optional | See provider docs |
| `url_path_map.path_rule.rewrite_rule_set_id` | `"string"` | computed-only | See provider docs |
| `url_path_map.path_rule.rewrite_rule_set_name` | `"string"` | optional | See provider docs |
| `waf_configuration` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `waf_configuration.enabled` | `"bool"` | required | See provider docs |
| `waf_configuration.file_upload_limit_mb` | `"number"` | optional | See provider docs |
| `waf_configuration.firewall_mode` | `"string"` | required | See provider docs |
| `waf_configuration.max_request_body_size_kb` | `"number"` | optional | See provider docs |
| `waf_configuration.request_body_check` | `"bool"` | optional | See provider docs |
| `waf_configuration.rule_set_type` | `"string"` | optional | See provider docs |
| `waf_configuration.rule_set_version` | `"string"` | required | See provider docs |
| `waf_configuration.disabled_rule_group` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `waf_configuration.disabled_rule_group.rule_group_name` | `"string"` | required | See provider docs |
| `waf_configuration.disabled_rule_group.rules` | `["list","number"]` | optional | See provider docs |
| `waf_configuration.exclusion` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `waf_configuration.exclusion.match_variable` | `"string"` | required | See provider docs |
| `waf_configuration.exclusion.selector` | `"string"` | optional | See provider docs |
| `waf_configuration.exclusion.selector_match_operator` | `"string"` | optional | See provider docs |
