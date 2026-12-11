# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# arn: "string" — computed-only.
# id: "string" — optional, computed/defaultable.
# owner_id: "string" — computed-only.
# propagating_vgws: ["set","string"] — optional, computed/defaultable.
# route: ["set",["object",{"carrier_gateway_id":"string","cidr_block":"string","core_network_arn":"string","destination_prefix_list_id":"string","egress_only_gateway_id":"string","gateway_id":"string","ipv6_cidr_block":"string","local_gateway_id":"string","nat_gateway_id":"string","network_interface_id":"string","transit_gateway_id":"string","vpc_endpoint_id":"string","vpc_peering_connection_id":"string"}]] — optional, computed/defaultable.
# tags: ["map","string"] — optional.
# tags_all: ["map","string"] — optional, computed/defaultable.
# vpc_id: "string" — required.
# timeouts { ... } — nested block (single; min=0; max=unspecified)
# timeouts.create: "string" — optional.
# timeouts.delete: "string" — optional.
# timeouts.update: "string" — optional.
