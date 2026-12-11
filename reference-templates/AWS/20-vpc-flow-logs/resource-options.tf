# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# arn: "string" â€” computed-only.
# deliver_cross_account_role: "string" â€” optional.
# eni_id: "string" â€” optional.
# iam_role_arn: "string" â€” optional.
# id: "string" â€” optional, computed/defaultable.
# log_destination: "string" â€” optional, computed/defaultable.
# log_destination_type: "string" â€” optional.
# log_format: "string" â€” optional, computed/defaultable.
# log_group_name: "string" â€” optional, computed/defaultable, deprecated.
# max_aggregation_interval: "number" â€” optional.
# subnet_id: "string" â€” optional.
# tags: ["map","string"] â€” optional.
# tags_all: ["map","string"] â€” optional, computed/defaultable.
# traffic_type: "string" â€” optional.
# transit_gateway_attachment_id: "string" â€” optional.
# transit_gateway_id: "string" â€” optional.
# vpc_id: "string" â€” optional.
# destination_options { ... } â€” nested block (list; min=0; max=1)
# destination_options.file_format: "string" â€” optional.
# destination_options.hive_compatible_partitions: "bool" â€” optional.
# destination_options.per_hour_partition: "bool" â€” optional.
