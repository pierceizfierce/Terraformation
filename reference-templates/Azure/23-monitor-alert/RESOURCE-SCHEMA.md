# azurerm_monitor_metric_alert: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `auto_mitigate` | `"bool"` | optional | See provider docs |
| `description` | `"string"` | optional | See provider docs |
| `enabled` | `"bool"` | optional | See provider docs |
| `frequency` | `"string"` | optional | See provider docs |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `name` | `"string"` | required | See provider docs |
| `resource_group_name` | `"string"` | required | See provider docs |
| `scopes` | `["set","string"]` | required | See provider docs |
| `severity` | `"number"` | optional | See provider docs |
| `tags` | `["map","string"]` | optional | See provider docs |
| `target_resource_location` | `"string"` | optional, computed/defaultable | The location of the target pluginsdk. Required when using subscription, resource group scope or multiple scopes. |
| `target_resource_type` | `"string"` | optional, computed/defaultable | The resource type (e.g. Microsoft.Compute/virtualMachines) of the target pluginsdk. Required when using subscription, resource group scope or multiple scopes. |
| `window_size` | `"string"` | optional | See provider docs |
| `action` | nested block | set; min=0; max=unspecified | Consult provider docs for interactions |
| `action.action_group_id` | `"string"` | required | See provider docs |
| `action.webhook_properties` | `["map","string"]` | optional | See provider docs |
| `application_insights_web_test_location_availability_criteria` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `application_insights_web_test_location_availability_criteria.component_id` | `"string"` | required | See provider docs |
| `application_insights_web_test_location_availability_criteria.failed_location_count` | `"number"` | required | See provider docs |
| `application_insights_web_test_location_availability_criteria.web_test_id` | `"string"` | required | See provider docs |
| `criteria` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `criteria.aggregation` | `"string"` | required | See provider docs |
| `criteria.metric_name` | `"string"` | required | See provider docs |
| `criteria.metric_namespace` | `"string"` | required | See provider docs |
| `criteria.operator` | `"string"` | required | See provider docs |
| `criteria.skip_metric_validation` | `"bool"` | optional | See provider docs |
| `criteria.threshold` | `"number"` | required | See provider docs |
| `criteria.dimension` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `criteria.dimension.name` | `"string"` | required | See provider docs |
| `criteria.dimension.operator` | `"string"` | required | See provider docs |
| `criteria.dimension.values` | `["list","string"]` | required | See provider docs |
| `dynamic_criteria` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `dynamic_criteria.aggregation` | `"string"` | required | See provider docs |
| `dynamic_criteria.alert_sensitivity` | `"string"` | required | See provider docs |
| `dynamic_criteria.evaluation_failure_count` | `"number"` | optional | See provider docs |
| `dynamic_criteria.evaluation_total_count` | `"number"` | optional | See provider docs |
| `dynamic_criteria.ignore_data_before` | `"string"` | optional | See provider docs |
| `dynamic_criteria.metric_name` | `"string"` | required | See provider docs |
| `dynamic_criteria.metric_namespace` | `"string"` | required | See provider docs |
| `dynamic_criteria.operator` | `"string"` | required | See provider docs |
| `dynamic_criteria.skip_metric_validation` | `"bool"` | optional | See provider docs |
| `dynamic_criteria.dimension` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `dynamic_criteria.dimension.name` | `"string"` | required | See provider docs |
| `dynamic_criteria.dimension.operator` | `"string"` | required | See provider docs |
| `dynamic_criteria.dimension.values` | `["list","string"]` | required | See provider docs |
| `timeouts` | nested block | single; min=0; max=unspecified | Consult provider docs for interactions |
| `timeouts.create` | `"string"` | optional | See provider docs |
| `timeouts.delete` | `"string"` | optional | See provider docs |
| `timeouts.read` | `"string"` | optional | See provider docs |
| `timeouts.update` | `"string"` | optional | See provider docs |
