# aws_networkfirewall_firewall: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `arn` | `"string"` | computed-only | See provider docs |
| `delete_protection` | `"bool"` | optional | See provider docs |
| `description` | `"string"` | optional | See provider docs |
| `enabled_analysis_types` | `["set","string"]` | optional | See provider docs |
| `firewall_policy_arn` | `"string"` | required | See provider docs |
| `firewall_policy_change_protection` | `"bool"` | optional | See provider docs |
| `firewall_status` | `["list",["object",{"sync_states":["set",["object",{"attachment":["list",["object",{"endpoint_id":"string","subnet_id":"string"}]],"availability_zone":"string"}]]}]]` | computed-only | See provider docs |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `name` | `"string"` | required | See provider docs |
| `subnet_change_protection` | `"bool"` | optional | See provider docs |
| `tags` | `["map","string"]` | optional | See provider docs |
| `tags_all` | `["map","string"]` | optional, computed/defaultable | See provider docs |
| `update_token` | `"string"` | computed-only | See provider docs |
| `vpc_id` | `"string"` | required | See provider docs |
| `encryption_configuration` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `encryption_configuration.key_id` | `"string"` | optional | See provider docs |
| `encryption_configuration.type` | `"string"` | required | See provider docs |
| `subnet_mapping` | nested block | set; min=1; max=unspecified | Consult provider docs for interactions |
| `subnet_mapping.ip_address_type` | `"string"` | optional, computed/defaultable | See provider docs |
| `subnet_mapping.subnet_id` | `"string"` | required | See provider docs |
| `timeouts` | nested block | single; min=0; max=unspecified | Consult provider docs for interactions |
| `timeouts.create` | `"string"` | optional | See provider docs |
| `timeouts.delete` | `"string"` | optional | See provider docs |
| `timeouts.update` | `"string"` | optional | See provider docs |
