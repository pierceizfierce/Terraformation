# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# arn: "string" â€” computed-only.
# auto_accept: "bool" â€” optional.
# cidr_blocks: ["list","string"] â€” computed-only.
# dns_entry: ["list",["object",{"dns_name":"string","hosted_zone_id":"string"}]] â€” computed-only.
# id: "string" â€” optional, computed/defaultable.
# ip_address_type: "string" â€” optional, computed/defaultable.
# network_interface_ids: ["set","string"] â€” computed-only.
# owner_id: "string" â€” computed-only.
# policy: "string" â€” optional, computed/defaultable.
# prefix_list_id: "string" â€” computed-only.
# private_dns_enabled: "bool" â€” optional, computed/defaultable.
# requester_managed: "bool" â€” computed-only.
# resource_configuration_arn: "string" â€” optional.
# route_table_ids: ["set","string"] â€” optional, computed/defaultable.
# security_group_ids: ["set","string"] â€” optional, computed/defaultable.
# service_name: "string" â€” optional.
# service_network_arn: "string" â€” optional.
# service_region: "string" â€” optional, computed/defaultable.
# state: "string" â€” computed-only.
# subnet_ids: ["set","string"] â€” optional, computed/defaultable.
# tags: ["map","string"] â€” optional.
# tags_all: ["map","string"] â€” optional, computed/defaultable.
# vpc_endpoint_type: "string" â€” optional.
# vpc_id: "string" â€” required.
# dns_options { ... } â€” nested block (list; min=0; max=1)
# dns_options.dns_record_ip_type: "string" â€” optional, computed/defaultable.
# dns_options.private_dns_only_for_inbound_resolver_endpoint: "bool" â€” optional.
# subnet_configuration { ... } â€” nested block (set; min=0; max=unspecified)
# subnet_configuration.ipv4: "string" â€” optional.
# subnet_configuration.ipv6: "string" â€” optional.
# subnet_configuration.subnet_id: "string" â€” optional.
# timeouts { ... } â€” nested block (single; min=0; max=unspecified)
# timeouts.create: "string" â€” optional.
# timeouts.delete: "string" â€” optional.
# timeouts.update: "string" â€” optional.
