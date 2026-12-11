# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# id: "string" — optional, computed/defaultable.
# location: "string" — required.
# name: "string" — required.
# resource_group_name: "string" — required.
# security_rule: ["set",["object",{"access":"string","description":"string","destination_address_prefix":"string","destination_address_prefixes":["set","string"],"destination_application_security_group_ids":["set","string"],"destination_port_range":"string","destination_port_ranges":["set","string"],"direction":"string","name":"string","priority":"number","protocol":"string","source_address_prefix":"string","source_address_prefixes":["set","string"],"source_application_security_group_ids":["set","string"],"source_port_range":"string","source_port_ranges":["set","string"]}]] — optional, computed/defaultable.
# tags: ["map","string"] — optional.
# timeouts { ... } — nested block (single; min=0; max=unspecified)
# timeouts.create: "string" — optional.
# timeouts.delete: "string" — optional.
# timeouts.read: "string" — optional.
# timeouts.update: "string" — optional.
