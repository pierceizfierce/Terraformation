# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# actions_enabled: "bool" â€” optional.
# alarm_actions: ["set","string"] â€” optional.
# alarm_description: "string" â€” optional.
# alarm_name: "string" â€” required.
# arn: "string" â€” computed-only.
# comparison_operator: "string" â€” required.
# datapoints_to_alarm: "number" â€” optional.
# dimensions: ["map","string"] â€” optional.
# evaluate_low_sample_count_percentiles: "string" â€” optional, computed/defaultable.
# evaluation_periods: "number" â€” required.
# extended_statistic: "string" â€” optional.
# id: "string" â€” optional, computed/defaultable.
# insufficient_data_actions: ["set","string"] â€” optional.
# metric_name: "string" â€” optional.
# namespace: "string" â€” optional.
# ok_actions: ["set","string"] â€” optional.
# period: "number" â€” optional.
# statistic: "string" â€” optional.
# tags: ["map","string"] â€” optional.
# tags_all: ["map","string"] â€” optional, computed/defaultable.
# threshold: "number" â€” optional.
# threshold_metric_id: "string" â€” optional.
# treat_missing_data: "string" â€” optional.
# unit: "string" â€” optional.
# metric_query { ... } â€” nested block (set; min=0; max=unspecified)
# metric_query.account_id: "string" â€” optional.
# metric_query.expression: "string" â€” optional.
# metric_query.id: "string" â€” required.
# metric_query.label: "string" â€” optional.
# metric_query.period: "number" â€” optional.
# metric_query.return_data: "bool" â€” optional.
# metric_query.metric { ... } â€” nested block (list; min=0; max=1)
# metric_query.metric.dimensions: ["map","string"] â€” optional.
# metric_query.metric.metric_name: "string" â€” required.
# metric_query.metric.namespace: "string" â€” optional.
# metric_query.metric.period: "number" â€” required.
# metric_query.metric.stat: "string" â€” required.
# metric_query.metric.unit: "string" â€” optional.
