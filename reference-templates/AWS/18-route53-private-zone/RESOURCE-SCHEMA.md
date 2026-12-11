# aws_route53_zone: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `arn` | `"string"` | computed-only | See provider docs |
| `comment` | `"string"` | optional | See provider docs |
| `delegation_set_id` | `"string"` | optional | See provider docs |
| `force_destroy` | `"bool"` | optional | See provider docs |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `name` | `"string"` | required | See provider docs |
| `name_servers` | `["list","string"]` | computed-only | See provider docs |
| `primary_name_server` | `"string"` | computed-only | See provider docs |
| `tags` | `["map","string"]` | optional | See provider docs |
| `tags_all` | `["map","string"]` | optional, computed/defaultable | See provider docs |
| `zone_id` | `"string"` | computed-only | See provider docs |
| `timeouts` | nested block | single; min=0; max=unspecified | Consult provider docs for interactions |
| `timeouts.create` | `"string"` | optional | See provider docs |
| `timeouts.delete` | `"string"` | optional | See provider docs |
| `timeouts.update` | `"string"` | optional | See provider docs |
| `vpc` | nested block | set; min=0; max=unspecified | Consult provider docs for interactions |
| `vpc.vpc_id` | `"string"` | required | See provider docs |
| `vpc.vpc_region` | `"string"` | optional, computed/defaultable | See provider docs |
