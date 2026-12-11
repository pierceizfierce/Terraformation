# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# address_space: ["set","string"] — optional.
# bgp_community: "string" — optional.
# dns_servers: ["list","string"] — optional, computed/defaultable.
# edge_zone: "string" — optional.
# flow_timeout_in_minutes: "number" — optional.
# guid: "string" — computed-only.
# id: "string" — optional, computed/defaultable.
# location: "string" — required.
# name: "string" — required.
# private_endpoint_vnet_policies: "string" — optional.
# resource_group_name: "string" — required.
# subnet: ["set",["object",{"address_prefixes":["list","string"],"default_outbound_access_enabled":"bool","delegation":["list",["object",{"name":"string","service_delegation":["list",["object",{"actions":["set","string"],"name":"string"}]]}]],"id":"string","name":"string","private_endpoint_network_policies":"string","private_link_service_network_policies_enabled":"bool","route_table_id":"string","security_group":"string","service_endpoint_policy_ids":["set","string"],"service_endpoints":["set","string"]}]] — optional, computed/defaultable.
# tags: ["map","string"] — optional.
# ddos_protection_plan { ... } — nested block (list; min=0; max=1)
# ddos_protection_plan.enable: "bool" — required.
# ddos_protection_plan.id: "string" — required.
# encryption { ... } — nested block (list; min=0; max=1)
# encryption.enforcement: "string" — required.
# ip_address_pool { ... } — nested block (list; min=0; max=2)
# ip_address_pool.allocated_ip_address_prefixes: ["list","string"] — computed-only.
# ip_address_pool.id: "string" — required.
# ip_address_pool.number_of_ip_addresses: "string" — required.
# timeouts { ... } — nested block (single; min=0; max=unspecified)
# timeouts.create: "string" — optional.
# timeouts.delete: "string" — optional.
# timeouts.read: "string" — optional.
# timeouts.update: "string" — optional.
