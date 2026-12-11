# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# arn: "string" â€” computed-only.
# force_delete: "bool" â€” optional.
# id: "string" â€” optional, computed/defaultable.
# image_tag_mutability: "string" â€” optional.
# name: "string" â€” required.
# registry_id: "string" â€” computed-only.
# repository_url: "string" â€” computed-only.
# tags: ["map","string"] â€” optional.
# tags_all: ["map","string"] â€” optional, computed/defaultable.
# encryption_configuration { ... } â€” nested block (list; min=0; max=unspecified)
# encryption_configuration.encryption_type: "string" â€” optional.
# encryption_configuration.kms_key: "string" â€” optional, computed/defaultable.
# image_scanning_configuration { ... } â€” nested block (list; min=0; max=1)
# image_scanning_configuration.scan_on_push: "bool" â€” required.
# timeouts { ... } â€” nested block (single; min=0; max=unspecified)
# timeouts.delete: "string" â€” optional.
