# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# allow_classic_operations: "bool" â€” optional.
# authorization_key: "string" â€” optional, sensitive.
# bandwidth_in_gbps: "number" â€” optional.
# bandwidth_in_mbps: "number" â€” optional.
# express_route_port_id: "string" â€” optional.
# id: "string" â€” optional, computed/defaultable.
# location: "string" â€” required.
# name: "string" â€” required.
# peering_location: "string" â€” optional.
# rate_limiting_enabled: "bool" â€” optional.
# resource_group_name: "string" â€” required.
# service_key: "string" â€” computed-only, sensitive.
# service_provider_name: "string" â€” optional.
# service_provider_provisioning_state: "string" â€” computed-only.
# tags: ["map","string"] â€” optional.
# sku { ... } â€” nested block (list; min=1; max=1)
# sku.family: "string" â€” required.
# sku.tier: "string" â€” required.
# timeouts { ... } â€” nested block (single; min=0; max=unspecified)
# timeouts.create: "string" â€” optional.
# timeouts.delete: "string" â€” optional.
# timeouts.read: "string" â€” optional.
# timeouts.update: "string" â€” optional.
