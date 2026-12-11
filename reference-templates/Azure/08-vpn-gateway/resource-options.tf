# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# active_active: "bool" â€” optional, computed/defaultable.
# bgp_enabled: "bool" â€” optional, computed/defaultable.
# bgp_route_translation_for_nat_enabled: "bool" â€” optional.
# default_local_network_gateway_id: "string" â€” optional.
# dns_forwarding_enabled: "bool" â€” optional.
# edge_zone: "string" â€” optional.
# enable_bgp: "bool" â€” optional, computed/defaultable, deprecated.
# generation: "string" â€” optional, computed/defaultable.
# id: "string" â€” optional, computed/defaultable.
# ip_sec_replay_protection_enabled: "bool" â€” optional.
# location: "string" â€” required.
# name: "string" â€” required.
# private_ip_address_enabled: "bool" â€” optional.
# remote_vnet_traffic_enabled: "bool" â€” optional.
# resource_group_name: "string" â€” required.
# sku: "string" â€” required.
# tags: ["map","string"] â€” optional.
# type: "string" â€” required.
# virtual_wan_traffic_enabled: "bool" â€” optional.
# vpn_type: "string" â€” optional.
# bgp_settings { ... } â€” nested block (list; min=0; max=1)
# bgp_settings.asn: "number" â€” optional.
# bgp_settings.peer_weight: "number" â€” optional.
# bgp_settings.peering_addresses { ... } â€” nested block (list; min=0; max=2)
# bgp_settings.peering_addresses.apipa_addresses: ["list","string"] â€” optional.
# bgp_settings.peering_addresses.default_addresses: ["list","string"] â€” computed-only.
# bgp_settings.peering_addresses.ip_configuration_name: "string" â€” optional, computed/defaultable.
# bgp_settings.peering_addresses.tunnel_ip_addresses: ["list","string"] â€” computed-only.
# custom_route { ... } â€” nested block (list; min=0; max=1)
# custom_route.address_prefixes: ["set","string"] â€” optional.
# ip_configuration { ... } â€” nested block (list; min=1; max=3)
# ip_configuration.name: "string" â€” optional.
# ip_configuration.private_ip_address_allocation: "string" â€” optional.
# ip_configuration.public_ip_address_id: "string" â€” optional.
# ip_configuration.subnet_id: "string" â€” required.
# policy_group { ... } â€” nested block (list; min=0; max=unspecified)
# policy_group.is_default: "bool" â€” optional.
# policy_group.name: "string" â€” required.
# policy_group.priority: "number" â€” optional.
# policy_group.policy_member { ... } â€” nested block (list; min=1; max=unspecified)
# policy_group.policy_member.name: "string" â€” required.
# policy_group.policy_member.type: "string" â€” required.
# policy_group.policy_member.value: "string" â€” required.
# timeouts { ... } â€” nested block (single; min=0; max=unspecified)
# timeouts.create: "string" â€” optional.
# timeouts.delete: "string" â€” optional.
# timeouts.read: "string" â€” optional.
# timeouts.update: "string" â€” optional.
# vpn_client_configuration { ... } â€” nested block (list; min=0; max=1)
# vpn_client_configuration.aad_audience: "string" â€” optional.
# vpn_client_configuration.aad_issuer: "string" â€” optional.
# vpn_client_configuration.aad_tenant: "string" â€” optional.
# vpn_client_configuration.address_space: ["list","string"] â€” required.
# vpn_client_configuration.radius_server_address: "string" â€” optional.
# vpn_client_configuration.radius_server_secret: "string" â€” optional.
# vpn_client_configuration.vpn_auth_types: ["set","string"] â€” optional, computed/defaultable.
# vpn_client_configuration.vpn_client_protocols: ["set","string"] â€” optional, computed/defaultable.
# vpn_client_configuration.ipsec_policy { ... } â€” nested block (list; min=0; max=1)
# vpn_client_configuration.ipsec_policy.dh_group: "string" â€” required.
# vpn_client_configuration.ipsec_policy.ike_encryption: "string" â€” required.
# vpn_client_configuration.ipsec_policy.ike_integrity: "string" â€” required.
# vpn_client_configuration.ipsec_policy.ipsec_encryption: "string" â€” required.
# vpn_client_configuration.ipsec_policy.ipsec_integrity: "string" â€” required.
# vpn_client_configuration.ipsec_policy.pfs_group: "string" â€” required.
# vpn_client_configuration.ipsec_policy.sa_data_size_in_kilobytes: "number" â€” required.
# vpn_client_configuration.ipsec_policy.sa_lifetime_in_seconds: "number" â€” required.
# vpn_client_configuration.radius_server { ... } â€” nested block (list; min=0; max=unspecified)
# vpn_client_configuration.radius_server.address: "string" â€” required.
# vpn_client_configuration.radius_server.score: "number" â€” required.
# vpn_client_configuration.radius_server.secret: "string" â€” required, sensitive.
# vpn_client_configuration.revoked_certificate { ... } â€” nested block (set; min=0; max=unspecified)
# vpn_client_configuration.revoked_certificate.name: "string" â€” required.
# vpn_client_configuration.revoked_certificate.thumbprint: "string" â€” required.
# vpn_client_configuration.root_certificate { ... } â€” nested block (set; min=0; max=unspecified)
# vpn_client_configuration.root_certificate.name: "string" â€” required.
# vpn_client_configuration.root_certificate.public_cert_data: "string" â€” required.
# vpn_client_configuration.virtual_network_gateway_client_connection { ... } â€” nested block (list; min=0; max=unspecified)
# vpn_client_configuration.virtual_network_gateway_client_connection.address_prefixes: ["list","string"] â€” required.
# vpn_client_configuration.virtual_network_gateway_client_connection.name: "string" â€” required.
# vpn_client_configuration.virtual_network_gateway_client_connection.policy_group_names: ["list","string"] â€” required.
