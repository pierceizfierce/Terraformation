# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# arn: "string" â€” computed-only.
# assume_role_policy: "string" â€” required.
# create_date: "string" â€” computed-only.
# description: "string" â€” optional.
# force_detach_policies: "bool" â€” optional.
# id: "string" â€” optional, computed/defaultable.
# managed_policy_arns: ["set","string"] â€” optional, computed/defaultable, deprecated.
# max_session_duration: "number" â€” optional.
# name: "string" â€” optional, computed/defaultable.
# name_prefix: "string" â€” optional, computed/defaultable.
# path: "string" â€” optional.
# permissions_boundary: "string" â€” optional.
# tags: ["map","string"] â€” optional.
# tags_all: ["map","string"] â€” optional, computed/defaultable.
# unique_id: "string" â€” computed-only.
# inline_policy { ... } â€” nested block (set; min=0; max=unspecified)
# inline_policy.name: "string" â€” optional.
# inline_policy.policy: "string" â€” optional.
