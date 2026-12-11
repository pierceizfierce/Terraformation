# aws_flow_log: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `arn` | `"string"` | computed-only | See provider docs |
| `deliver_cross_account_role` | `"string"` | optional | See provider docs |
| `eni_id` | `"string"` | optional | See provider docs |
| `iam_role_arn` | `"string"` | optional | See provider docs |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `log_destination` | `"string"` | optional, computed/defaultable | See provider docs |
| `log_destination_type` | `"string"` | optional | See provider docs |
| `log_format` | `"string"` | optional, computed/defaultable | See provider docs |
| `log_group_name` | `"string"` | optional, computed/defaultable, deprecated | See provider docs |
| `max_aggregation_interval` | `"number"` | optional | See provider docs |
| `subnet_id` | `"string"` | optional | See provider docs |
| `tags` | `["map","string"]` | optional | See provider docs |
| `tags_all` | `["map","string"]` | optional, computed/defaultable | See provider docs |
| `traffic_type` | `"string"` | optional | See provider docs |
| `transit_gateway_attachment_id` | `"string"` | optional | See provider docs |
| `transit_gateway_id` | `"string"` | optional | See provider docs |
| `vpc_id` | `"string"` | optional | See provider docs |
| `destination_options` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `destination_options.file_format` | `"string"` | optional | See provider docs |
| `destination_options.hive_compatible_partitions` | `"bool"` | optional | See provider docs |
| `destination_options.per_hour_partition` | `"bool"` | optional | See provider docs |
