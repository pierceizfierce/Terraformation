# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# id: "string" â€” optional, computed/defaultable.
# max_number_of_record_sets: "number" â€” computed-only.
# max_number_of_virtual_network_links: "number" â€” computed-only.
# max_number_of_virtual_network_links_with_registration: "number" â€” computed-only.
# name: "string" â€” required.
# number_of_record_sets: "number" â€” computed-only.
# resource_group_name: "string" â€” required.
# tags: ["map","string"] â€” optional.
# soa_record { ... } â€” nested block (list; min=0; max=1)
# soa_record.email: "string" â€” required.
# soa_record.expire_time: "number" â€” optional.
# soa_record.fqdn: "string" â€” computed-only.
# soa_record.host_name: "string" â€” computed-only.
# soa_record.minimum_ttl: "number" â€” optional.
# soa_record.refresh_time: "number" â€” optional.
# soa_record.retry_time: "number" â€” optional.
# soa_record.serial_number: "number" â€” computed-only.
# soa_record.tags: ["map","string"] â€” optional.
# soa_record.ttl: "number" â€” optional.
# timeouts { ... } â€” nested block (single; min=0; max=unspecified)
# timeouts.create: "string" â€” optional.
# timeouts.delete: "string" â€” optional.
# timeouts.read: "string" â€” optional.
# timeouts.update: "string" â€” optional.
