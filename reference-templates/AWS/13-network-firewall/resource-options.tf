# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# arn: "string" â€” computed-only.
# delete_protection: "bool" â€” optional.
# description: "string" â€” optional.
# enabled_analysis_types: ["set","string"] â€” optional.
# firewall_policy_arn: "string" â€” required.
# firewall_policy_change_protection: "bool" â€” optional.
# firewall_status: ["list",["object",{"sync_states":["set",["object",{"attachment":["list",["object",{"endpoint_id":"string","subnet_id":"string"}]],"availability_zone":"string"}]]}]] â€” computed-only.
# id: "string" â€” optional, computed/defaultable.
# name: "string" â€” required.
# subnet_change_protection: "bool" â€” optional.
# tags: ["map","string"] â€” optional.
# tags_all: ["map","string"] â€” optional, computed/defaultable.
# update_token: "string" â€” computed-only.
# vpc_id: "string" â€” required.
# encryption_configuration { ... } â€” nested block (list; min=0; max=1)
# encryption_configuration.key_id: "string" â€” optional.
# encryption_configuration.type: "string" â€” required.
# subnet_mapping { ... } â€” nested block (set; min=1; max=unspecified)
# subnet_mapping.ip_address_type: "string" â€” optional, computed/defaultable.
# subnet_mapping.subnet_id: "string" â€” required.
# timeouts { ... } â€” nested block (single; min=0; max=unspecified)
# timeouts.create: "string" â€” optional.
# timeouts.delete: "string" â€” optional.
# timeouts.update: "string" â€” optional.
