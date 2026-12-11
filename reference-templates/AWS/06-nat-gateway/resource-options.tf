# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# allocation_id: "string" â€” optional.
# association_id: "string" â€” computed-only.
# connectivity_type: "string" â€” optional.
# id: "string" â€” optional, computed/defaultable.
# network_interface_id: "string" â€” computed-only.
# private_ip: "string" â€” optional, computed/defaultable.
# public_ip: "string" â€” computed-only.
# secondary_allocation_ids: ["set","string"] â€” optional.
# secondary_private_ip_address_count: "number" â€” optional, computed/defaultable.
# secondary_private_ip_addresses: ["set","string"] â€” optional, computed/defaultable.
# subnet_id: "string" â€” required.
# tags: ["map","string"] â€” optional.
# tags_all: ["map","string"] â€” optional, computed/defaultable.
# timeouts { ... } â€” nested block (single; min=0; max=unspecified)
# timeouts.create: "string" â€” optional.
# timeouts.delete: "string" â€” optional.
# timeouts.update: "string" â€” optional.
