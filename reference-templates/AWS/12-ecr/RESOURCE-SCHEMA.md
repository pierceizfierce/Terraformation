# aws_ecr_repository: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `arn` | `"string"` | computed-only | See provider docs |
| `force_delete` | `"bool"` | optional | See provider docs |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `image_tag_mutability` | `"string"` | optional | See provider docs |
| `name` | `"string"` | required | See provider docs |
| `registry_id` | `"string"` | computed-only | See provider docs |
| `repository_url` | `"string"` | computed-only | See provider docs |
| `tags` | `["map","string"]` | optional | See provider docs |
| `tags_all` | `["map","string"]` | optional, computed/defaultable | See provider docs |
| `encryption_configuration` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `encryption_configuration.encryption_type` | `"string"` | optional | See provider docs |
| `encryption_configuration.kms_key` | `"string"` | optional, computed/defaultable | See provider docs |
| `image_scanning_configuration` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `image_scanning_configuration.scan_on_push` | `"bool"` | required | See provider docs |
| `timeouts` | nested block | single; min=0; max=unspecified | Consult provider docs for interactions |
| `timeouts.delete` | `"string"` | optional | See provider docs |
