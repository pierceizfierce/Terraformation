# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# accept_status: "string" â€” computed-only.
# auto_accept: "bool" â€” optional.
# id: "string" â€” optional, computed/defaultable.
# peer_owner_id: "string" â€” optional, computed/defaultable.
# peer_region: "string" â€” optional, computed/defaultable.
# peer_vpc_id: "string" â€” required.
# tags: ["map","string"] â€” optional.
# tags_all: ["map","string"] â€” optional, computed/defaultable.
# vpc_id: "string" â€” required.
# accepter { ... } â€” nested block (list; min=0; max=1)
# accepter.allow_remote_vpc_dns_resolution: "bool" â€” optional.
# requester { ... } â€” nested block (list; min=0; max=1)
# requester.allow_remote_vpc_dns_resolution: "bool" â€” optional.
# timeouts { ... } â€” nested block (single; min=0; max=unspecified)
# timeouts.create: "string" â€” optional.
# timeouts.delete: "string" â€” optional.
# timeouts.update: "string" â€” optional.
