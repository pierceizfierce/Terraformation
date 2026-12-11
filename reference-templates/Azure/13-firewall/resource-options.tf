# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# dns_proxy_enabled: "bool" â€” optional, computed/defaultable.
# dns_servers: ["list","string"] â€” optional.
# firewall_policy_id: "string" â€” optional.
# id: "string" â€” optional, computed/defaultable.
# location: "string" â€” required.
# name: "string" â€” required.
# private_ip_ranges: ["set","string"] â€” optional.
# resource_group_name: "string" â€” required.
# sku_name: "string" â€” required.
# sku_tier: "string" â€” required.
# tags: ["map","string"] â€” optional.
# threat_intel_mode: "string" â€” optional, computed/defaultable.
# zones: ["set","string"] â€” optional.
# ip_configuration { ... } â€” nested block (list; min=0; max=unspecified)
# ip_configuration.name: "string" â€” required.
# ip_configuration.private_ip_address: "string" â€” computed-only.
# ip_configuration.public_ip_address_id: "string" â€” optional.
# ip_configuration.subnet_id: "string" â€” optional.
# management_ip_configuration { ... } â€” nested block (list; min=0; max=1)
# management_ip_configuration.name: "string" â€” required.
# management_ip_configuration.private_ip_address: "string" â€” computed-only.
# management_ip_configuration.public_ip_address_id: "string" â€” required.
# management_ip_configuration.subnet_id: "string" â€” required.
# timeouts { ... } â€” nested block (single; min=0; max=unspecified)
# timeouts.create: "string" â€” optional.
# timeouts.delete: "string" â€” optional.
# timeouts.read: "string" â€” optional.
# timeouts.update: "string" â€” optional.
# virtual_hub { ... } â€” nested block (list; min=0; max=1)
# virtual_hub.private_ip_address: "string" â€” computed-only.
# virtual_hub.public_ip_addresses: ["list","string"] â€” computed-only.
# virtual_hub.public_ip_count: "number" â€” optional.
# virtual_hub.virtual_hub_id: "string" â€” required.
