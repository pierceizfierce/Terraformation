# aws_iam_role: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `arn` | `"string"` | computed-only | See provider docs |
| `assume_role_policy` | `"string"` | required | See provider docs |
| `create_date` | `"string"` | computed-only | See provider docs |
| `description` | `"string"` | optional | See provider docs |
| `force_detach_policies` | `"bool"` | optional | See provider docs |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `managed_policy_arns` | `["set","string"]` | optional, computed/defaultable, deprecated | See provider docs |
| `max_session_duration` | `"number"` | optional | See provider docs |
| `name` | `"string"` | optional, computed/defaultable | See provider docs |
| `name_prefix` | `"string"` | optional, computed/defaultable | See provider docs |
| `path` | `"string"` | optional | See provider docs |
| `permissions_boundary` | `"string"` | optional | See provider docs |
| `tags` | `["map","string"]` | optional | See provider docs |
| `tags_all` | `["map","string"]` | optional, computed/defaultable | See provider docs |
| `unique_id` | `"string"` | computed-only | See provider docs |
| `inline_policy` | nested block | set; min=0; max=unspecified | Consult provider docs for interactions |
| `inline_policy.name` | `"string"` | optional | See provider docs |
| `inline_policy.policy` | `"string"` | optional | See provider docs |
