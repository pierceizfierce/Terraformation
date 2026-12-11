# aws_secretsmanager_secret: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `arn` | `"string"` | computed-only | See provider docs |
| `description` | `"string"` | optional | See provider docs |
| `force_overwrite_replica_secret` | `"bool"` | optional | See provider docs |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `kms_key_id` | `"string"` | optional | See provider docs |
| `name` | `"string"` | optional, computed/defaultable | See provider docs |
| `name_prefix` | `"string"` | optional, computed/defaultable | See provider docs |
| `policy` | `"string"` | optional, computed/defaultable | See provider docs |
| `recovery_window_in_days` | `"number"` | optional | See provider docs |
| `tags` | `["map","string"]` | optional | See provider docs |
| `tags_all` | `["map","string"]` | optional, computed/defaultable | See provider docs |
| `replica` | nested block | set; min=0; max=unspecified | Consult provider docs for interactions |
| `replica.kms_key_id` | `"string"` | optional, computed/defaultable | See provider docs |
| `replica.last_accessed_date` | `"string"` | computed-only | See provider docs |
| `replica.region` | `"string"` | required | See provider docs |
| `replica.status` | `"string"` | computed-only | See provider docs |
| `replica.status_message` | `"string"` | computed-only | See provider docs |
