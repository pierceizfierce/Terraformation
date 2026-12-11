# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# admin_enabled: "bool" â€” optional.
# admin_password: "string" â€” computed-only, sensitive.
# admin_username: "string" â€” computed-only.
# anonymous_pull_enabled: "bool" â€” optional.
# data_endpoint_enabled: "bool" â€” optional.
# data_endpoint_host_names: ["set","string"] â€” computed-only.
# encryption: ["list",["object",{"identity_client_id":"string","key_vault_key_id":"string"}]] â€” optional, computed/defaultable.
# export_policy_enabled: "bool" â€” optional.
# id: "string" â€” optional, computed/defaultable.
# location: "string" â€” required.
# login_server: "string" â€” computed-only.
# name: "string" â€” required.
# network_rule_bypass_option: "string" â€” optional.
# network_rule_set: ["list",["object",{"default_action":"string","ip_rule":["set",["object",{"action":"string","ip_range":"string"}]]}]] â€” optional, computed/defaultable.
# public_network_access_enabled: "bool" â€” optional.
# quarantine_policy_enabled: "bool" â€” optional.
# resource_group_name: "string" â€” required.
# retention_policy_in_days: "number" â€” optional.
# sku: "string" â€” required.
# tags: ["map","string"] â€” optional.
# trust_policy_enabled: "bool" â€” optional.
# zone_redundancy_enabled: "bool" â€” optional.
# georeplications { ... } â€” nested block (list; min=0; max=unspecified)
# georeplications.location: "string" â€” required.
# georeplications.regional_endpoint_enabled: "bool" â€” optional.
# georeplications.tags: ["map","string"] â€” optional.
# georeplications.zone_redundancy_enabled: "bool" â€” optional.
# identity { ... } â€” nested block (list; min=0; max=1)
# identity.identity_ids: ["set","string"] â€” optional.
# identity.principal_id: "string" â€” computed-only.
# identity.tenant_id: "string" â€” computed-only.
# identity.type: "string" â€” required.
# timeouts { ... } â€” nested block (single; min=0; max=unspecified)
# timeouts.create: "string" â€” optional.
# timeouts.delete: "string" â€” optional.
# timeouts.read: "string" â€” optional.
# timeouts.update: "string" â€” optional.
