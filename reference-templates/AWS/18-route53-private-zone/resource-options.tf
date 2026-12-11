# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# arn: "string" â€” computed-only.
# comment: "string" â€” optional.
# delegation_set_id: "string" â€” optional.
# force_destroy: "bool" â€” optional.
# id: "string" â€” optional, computed/defaultable.
# name: "string" â€” required.
# name_servers: ["list","string"] â€” computed-only.
# primary_name_server: "string" â€” computed-only.
# tags: ["map","string"] â€” optional.
# tags_all: ["map","string"] â€” optional, computed/defaultable.
# zone_id: "string" â€” computed-only.
# timeouts { ... } â€” nested block (single; min=0; max=unspecified)
# timeouts.create: "string" â€” optional.
# timeouts.delete: "string" â€” optional.
# timeouts.update: "string" â€” optional.
# vpc { ... } â€” nested block (set; min=0; max=unspecified)
# vpc.vpc_id: "string" â€” required.
# vpc.vpc_region: "string" â€” optional, computed/defaultable.
