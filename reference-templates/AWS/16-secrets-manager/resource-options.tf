# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# arn: "string" â€” computed-only.
# description: "string" â€” optional.
# force_overwrite_replica_secret: "bool" â€” optional.
# id: "string" â€” optional, computed/defaultable.
# kms_key_id: "string" â€” optional.
# name: "string" â€” optional, computed/defaultable.
# name_prefix: "string" â€” optional, computed/defaultable.
# policy: "string" â€” optional, computed/defaultable.
# recovery_window_in_days: "number" â€” optional.
# tags: ["map","string"] â€” optional.
# tags_all: ["map","string"] â€” optional, computed/defaultable.
# replica { ... } â€” nested block (set; min=0; max=unspecified)
# replica.kms_key_id: "string" â€” optional, computed/defaultable.
# replica.last_accessed_date: "string" â€” computed-only.
# replica.region: "string" â€” required.
# replica.status: "string" â€” computed-only.
# replica.status_message: "string" â€” computed-only.
