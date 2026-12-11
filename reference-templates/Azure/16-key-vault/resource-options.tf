# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# access_policy: ["list",["object",{"application_id":"string","certificate_permissions":["list","string"],"key_permissions":["list","string"],"object_id":"string","secret_permissions":["list","string"],"storage_permissions":["list","string"],"tenant_id":"string"}]] â€” optional, computed/defaultable.
# enable_rbac_authorization: "bool" â€” optional, computed/defaultable, deprecated.
# enabled_for_deployment: "bool" â€” optional.
# enabled_for_disk_encryption: "bool" â€” optional.
# enabled_for_template_deployment: "bool" â€” optional.
# id: "string" â€” optional, computed/defaultable.
# location: "string" â€” required.
# name: "string" â€” required.
# public_network_access_enabled: "bool" â€” optional.
# purge_protection_enabled: "bool" â€” optional.
# rbac_authorization_enabled: "bool" â€” optional, computed/defaultable.
# resource_group_name: "string" â€” required.
# sku_name: "string" â€” required.
# soft_delete_retention_days: "number" â€” optional.
# tags: ["map","string"] â€” optional.
# tenant_id: "string" â€” required.
# vault_uri: "string" â€” computed-only.
# contact { ... } â€” nested block (set; min=0; max=unspecified)
# contact.email: "string" â€” required.
# contact.name: "string" â€” optional.
# contact.phone: "string" â€” optional.
# network_acls { ... } â€” nested block (list; min=0; max=1)
# network_acls.bypass: "string" â€” required.
# network_acls.default_action: "string" â€” required.
# network_acls.ip_rules: ["set","string"] â€” optional.
# network_acls.virtual_network_subnet_ids: ["set","string"] â€” optional.
# timeouts { ... } â€” nested block (single; min=0; max=unspecified)
# timeouts.create: "string" â€” optional.
# timeouts.delete: "string" â€” optional.
# timeouts.read: "string" â€” optional.
# timeouts.update: "string" â€” optional.
