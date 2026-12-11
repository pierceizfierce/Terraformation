# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# custom_dns_configs: ["list",["object",{"fqdn":"string","ip_addresses":["list","string"]}]] â€” computed-only.
# custom_network_interface_name: "string" â€” optional.
# id: "string" â€” optional, computed/defaultable.
# location: "string" â€” required.
# name: "string" â€” required.
# network_interface: ["list",["object",{"id":"string","name":"string"}]] â€” computed-only.
# private_dns_zone_configs: ["list",["object",{"id":"string","name":"string","private_dns_zone_id":"string","record_sets":["list",["object",{"fqdn":"string","ip_addresses":["list","string"],"name":"string","ttl":"number","type":"string"}]]}]] â€” computed-only.
# resource_group_name: "string" â€” required.
# subnet_id: "string" â€” required.
# tags: ["map","string"] â€” optional.
# ip_configuration { ... } â€” nested block (list; min=0; max=unspecified)
# ip_configuration.member_name: "string" â€” optional, computed/defaultable.
# ip_configuration.name: "string" â€” required.
# ip_configuration.private_ip_address: "string" â€” required.
# ip_configuration.subresource_name: "string" â€” optional.
# private_dns_zone_group { ... } â€” nested block (list; min=0; max=1)
# private_dns_zone_group.id: "string" â€” computed-only.
# private_dns_zone_group.name: "string" â€” required.
# private_dns_zone_group.private_dns_zone_ids: ["list","string"] â€” required.
# private_service_connection { ... } â€” nested block (list; min=1; max=1)
# private_service_connection.is_manual_connection: "bool" â€” required.
# private_service_connection.name: "string" â€” required.
# private_service_connection.private_connection_resource_alias: "string" â€” optional.
# private_service_connection.private_connection_resource_id: "string" â€” optional.
# private_service_connection.private_ip_address: "string" â€” computed-only.
# private_service_connection.request_message: "string" â€” optional.
# private_service_connection.subresource_names: ["list","string"] â€” optional.
# timeouts { ... } â€” nested block (single; min=0; max=unspecified)
# timeouts.create: "string" â€” optional.
# timeouts.delete: "string" â€” optional.
# timeouts.read: "string" â€” optional.
# timeouts.update: "string" â€” optional.
