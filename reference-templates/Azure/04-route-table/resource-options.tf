# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# bgp_route_propagation_enabled: "bool" — optional.
# id: "string" — optional, computed/defaultable.
# location: "string" — required.
# name: "string" — required.
# resource_group_name: "string" — required.
# route: ["set",["object",{"address_prefix":"string","name":"string","next_hop_in_ip_address":"string","next_hop_type":"string"}]] — optional, computed/defaultable.
# subnets: ["set","string"] — computed-only.
# tags: ["map","string"] — optional.
# timeouts { ... } — nested block (single; min=0; max=unspecified)
# timeouts.create: "string" — optional.
# timeouts.delete: "string" — optional.
# timeouts.read: "string" — optional.
# timeouts.update: "string" — optional.
