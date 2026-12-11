# azurerm_network_watcher_flow_log: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `enabled` | `"bool"` | required | See provider docs |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `location` | `"string"` | optional, computed/defaultable | See provider docs |
| `name` | `"string"` | required | See provider docs |
| `network_security_group_id` | `"string"` | optional, computed/defaultable, deprecated | See provider docs |
| `network_watcher_name` | `"string"` | required | See provider docs |
| `resource_group_name` | `"string"` | required | See provider docs |
| `storage_account_id` | `"string"` | required | See provider docs |
| `tags` | `["map","string"]` | optional | See provider docs |
| `target_resource_id` | `"string"` | optional, computed/defaultable | See provider docs |
| `version` | `"number"` | optional | See provider docs |
| `retention_policy` | nested block | list; min=1; max=1 | Consult provider docs for interactions |
| `retention_policy.days` | `"number"` | required | See provider docs |
| `retention_policy.enabled` | `"bool"` | required | See provider docs |
| `timeouts` | nested block | single; min=0; max=unspecified | Consult provider docs for interactions |
| `timeouts.create` | `"string"` | optional | See provider docs |
| `timeouts.delete` | `"string"` | optional | See provider docs |
| `timeouts.read` | `"string"` | optional | See provider docs |
| `timeouts.update` | `"string"` | optional | See provider docs |
| `traffic_analytics` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `traffic_analytics.enabled` | `"bool"` | required | See provider docs |
| `traffic_analytics.interval_in_minutes` | `"number"` | optional | See provider docs |
| `traffic_analytics.workspace_id` | `"string"` | required | See provider docs |
| `traffic_analytics.workspace_region` | `"string"` | required | See provider docs |
| `traffic_analytics.workspace_resource_id` | `"string"` | required | See provider docs |
