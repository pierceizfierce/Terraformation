# azurerm_virtual_network_gateway: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `active_active` | `"bool"` | optional, computed/defaultable | See provider docs |
| `bgp_enabled` | `"bool"` | optional, computed/defaultable | See provider docs |
| `bgp_route_translation_for_nat_enabled` | `"bool"` | optional | See provider docs |
| `default_local_network_gateway_id` | `"string"` | optional | See provider docs |
| `dns_forwarding_enabled` | `"bool"` | optional | See provider docs |
| `edge_zone` | `"string"` | optional | See provider docs |
| `enable_bgp` | `"bool"` | optional, computed/defaultable, deprecated | See provider docs |
| `generation` | `"string"` | optional, computed/defaultable | See provider docs |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `ip_sec_replay_protection_enabled` | `"bool"` | optional | See provider docs |
| `location` | `"string"` | required | See provider docs |
| `name` | `"string"` | required | See provider docs |
| `private_ip_address_enabled` | `"bool"` | optional | See provider docs |
| `remote_vnet_traffic_enabled` | `"bool"` | optional | See provider docs |
| `resource_group_name` | `"string"` | required | See provider docs |
| `sku` | `"string"` | required | See provider docs |
| `tags` | `["map","string"]` | optional | See provider docs |
| `type` | `"string"` | required | See provider docs |
| `virtual_wan_traffic_enabled` | `"bool"` | optional | See provider docs |
| `vpn_type` | `"string"` | optional | See provider docs |
| `bgp_settings` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `bgp_settings.asn` | `"number"` | optional | See provider docs |
| `bgp_settings.peer_weight` | `"number"` | optional | See provider docs |
| `bgp_settings.peering_addresses` | nested block | list; min=0; max=2 | Consult provider docs for interactions |
| `bgp_settings.peering_addresses.apipa_addresses` | `["list","string"]` | optional | See provider docs |
| `bgp_settings.peering_addresses.default_addresses` | `["list","string"]` | computed-only | See provider docs |
| `bgp_settings.peering_addresses.ip_configuration_name` | `"string"` | optional, computed/defaultable | See provider docs |
| `bgp_settings.peering_addresses.tunnel_ip_addresses` | `["list","string"]` | computed-only | See provider docs |
| `custom_route` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `custom_route.address_prefixes` | `["set","string"]` | optional | See provider docs |
| `ip_configuration` | nested block | list; min=1; max=3 | Consult provider docs for interactions |
| `ip_configuration.name` | `"string"` | optional | See provider docs |
| `ip_configuration.private_ip_address_allocation` | `"string"` | optional | See provider docs |
| `ip_configuration.public_ip_address_id` | `"string"` | optional | See provider docs |
| `ip_configuration.subnet_id` | `"string"` | required | See provider docs |
| `policy_group` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `policy_group.is_default` | `"bool"` | optional | See provider docs |
| `policy_group.name` | `"string"` | required | See provider docs |
| `policy_group.priority` | `"number"` | optional | See provider docs |
| `policy_group.policy_member` | nested block | list; min=1; max=unspecified | Consult provider docs for interactions |
| `policy_group.policy_member.name` | `"string"` | required | See provider docs |
| `policy_group.policy_member.type` | `"string"` | required | See provider docs |
| `policy_group.policy_member.value` | `"string"` | required | See provider docs |
| `timeouts` | nested block | single; min=0; max=unspecified | Consult provider docs for interactions |
| `timeouts.create` | `"string"` | optional | See provider docs |
| `timeouts.delete` | `"string"` | optional | See provider docs |
| `timeouts.read` | `"string"` | optional | See provider docs |
| `timeouts.update` | `"string"` | optional | See provider docs |
| `vpn_client_configuration` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `vpn_client_configuration.aad_audience` | `"string"` | optional | See provider docs |
| `vpn_client_configuration.aad_issuer` | `"string"` | optional | See provider docs |
| `vpn_client_configuration.aad_tenant` | `"string"` | optional | See provider docs |
| `vpn_client_configuration.address_space` | `["list","string"]` | required | See provider docs |
| `vpn_client_configuration.radius_server_address` | `"string"` | optional | See provider docs |
| `vpn_client_configuration.radius_server_secret` | `"string"` | optional | See provider docs |
| `vpn_client_configuration.vpn_auth_types` | `["set","string"]` | optional, computed/defaultable | See provider docs |
| `vpn_client_configuration.vpn_client_protocols` | `["set","string"]` | optional, computed/defaultable | See provider docs |
| `vpn_client_configuration.ipsec_policy` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `vpn_client_configuration.ipsec_policy.dh_group` | `"string"` | required | See provider docs |
| `vpn_client_configuration.ipsec_policy.ike_encryption` | `"string"` | required | See provider docs |
| `vpn_client_configuration.ipsec_policy.ike_integrity` | `"string"` | required | See provider docs |
| `vpn_client_configuration.ipsec_policy.ipsec_encryption` | `"string"` | required | See provider docs |
| `vpn_client_configuration.ipsec_policy.ipsec_integrity` | `"string"` | required | See provider docs |
| `vpn_client_configuration.ipsec_policy.pfs_group` | `"string"` | required | See provider docs |
| `vpn_client_configuration.ipsec_policy.sa_data_size_in_kilobytes` | `"number"` | required | See provider docs |
| `vpn_client_configuration.ipsec_policy.sa_lifetime_in_seconds` | `"number"` | required | See provider docs |
| `vpn_client_configuration.radius_server` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `vpn_client_configuration.radius_server.address` | `"string"` | required | See provider docs |
| `vpn_client_configuration.radius_server.score` | `"number"` | required | See provider docs |
| `vpn_client_configuration.radius_server.secret` | `"string"` | required, sensitive | See provider docs |
| `vpn_client_configuration.revoked_certificate` | nested block | set; min=0; max=unspecified | Consult provider docs for interactions |
| `vpn_client_configuration.revoked_certificate.name` | `"string"` | required | See provider docs |
| `vpn_client_configuration.revoked_certificate.thumbprint` | `"string"` | required | See provider docs |
| `vpn_client_configuration.root_certificate` | nested block | set; min=0; max=unspecified | Consult provider docs for interactions |
| `vpn_client_configuration.root_certificate.name` | `"string"` | required | See provider docs |
| `vpn_client_configuration.root_certificate.public_cert_data` | `"string"` | required | See provider docs |
| `vpn_client_configuration.virtual_network_gateway_client_connection` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `vpn_client_configuration.virtual_network_gateway_client_connection.address_prefixes` | `["list","string"]` | required | See provider docs |
| `vpn_client_configuration.virtual_network_gateway_client_connection.name` | `"string"` | required | See provider docs |
| `vpn_client_configuration.virtual_network_gateway_client_connection.policy_group_names` | `["list","string"]` | required | See provider docs |
