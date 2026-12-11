# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# arn: "string" — computed-only.
# description: "string" — optional.
# egress: ["set",["object",{"cidr_blocks":["list","string"],"description":"string","from_port":"number","ipv6_cidr_blocks":["list","string"],"prefix_list_ids":["list","string"],"protocol":"string","security_groups":["set","string"],"self":"bool","to_port":"number"}]] — optional, computed/defaultable.
# id: "string" — optional, computed/defaultable.
# ingress: ["set",["object",{"cidr_blocks":["list","string"],"description":"string","from_port":"number","ipv6_cidr_blocks":["list","string"],"prefix_list_ids":["list","string"],"protocol":"string","security_groups":["set","string"],"self":"bool","to_port":"number"}]] — optional, computed/defaultable.
# name: "string" — optional, computed/defaultable.
# name_prefix: "string" — optional, computed/defaultable.
# owner_id: "string" — computed-only.
# revoke_rules_on_delete: "bool" — optional.
# tags: ["map","string"] — optional.
# tags_all: ["map","string"] — optional, computed/defaultable.
# vpc_id: "string" — optional, computed/defaultable.
# timeouts { ... } — nested block (single; min=0; max=unspecified)
# timeouts.create: "string" — optional.
# timeouts.delete: "string" — optional.
