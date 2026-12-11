# aws_cloudwatch_metric_alarm: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `actions_enabled` | `"bool"` | optional | See provider docs |
| `alarm_actions` | `["set","string"]` | optional | See provider docs |
| `alarm_description` | `"string"` | optional | See provider docs |
| `alarm_name` | `"string"` | required | See provider docs |
| `arn` | `"string"` | computed-only | See provider docs |
| `comparison_operator` | `"string"` | required | See provider docs |
| `datapoints_to_alarm` | `"number"` | optional | See provider docs |
| `dimensions` | `["map","string"]` | optional | See provider docs |
| `evaluate_low_sample_count_percentiles` | `"string"` | optional, computed/defaultable | See provider docs |
| `evaluation_periods` | `"number"` | required | See provider docs |
| `extended_statistic` | `"string"` | optional | See provider docs |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `insufficient_data_actions` | `["set","string"]` | optional | See provider docs |
| `metric_name` | `"string"` | optional | See provider docs |
| `namespace` | `"string"` | optional | See provider docs |
| `ok_actions` | `["set","string"]` | optional | See provider docs |
| `period` | `"number"` | optional | See provider docs |
| `statistic` | `"string"` | optional | See provider docs |
| `tags` | `["map","string"]` | optional | See provider docs |
| `tags_all` | `["map","string"]` | optional, computed/defaultable | See provider docs |
| `threshold` | `"number"` | optional | See provider docs |
| `threshold_metric_id` | `"string"` | optional | See provider docs |
| `treat_missing_data` | `"string"` | optional | See provider docs |
| `unit` | `"string"` | optional | See provider docs |
| `metric_query` | nested block | set; min=0; max=unspecified | Consult provider docs for interactions |
| `metric_query.account_id` | `"string"` | optional | See provider docs |
| `metric_query.expression` | `"string"` | optional | See provider docs |
| `metric_query.id` | `"string"` | required | See provider docs |
| `metric_query.label` | `"string"` | optional | See provider docs |
| `metric_query.period` | `"number"` | optional | See provider docs |
| `metric_query.return_data` | `"bool"` | optional | See provider docs |
| `metric_query.metric` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `metric_query.metric.dimensions` | `["map","string"]` | optional | See provider docs |
| `metric_query.metric.metric_name` | `"string"` | required | See provider docs |
| `metric_query.metric.namespace` | `"string"` | optional | See provider docs |
| `metric_query.metric.period` | `"number"` | required | See provider docs |
| `metric_query.metric.stat` | `"string"` | required | See provider docs |
| `metric_query.metric.unit` | `"string"` | optional | See provider docs |
