# aws_security_group: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `arn` | `"string"` | computed-only | See provider docs |
| `description` | `"string"` | optional | See provider docs |
| `egress` | `["set",["object",{"cidr_blocks":["list","string"],"description":"string","from_port":"number","ipv6_cidr_blocks":["list","string"],"prefix_list_ids":["list","string"],"protocol":"string","security_groups":["set","string"],"self":"bool","to_port":"number"}]]` | optional, computed/defaultable | See provider docs |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `ingress` | `["set",["object",{"cidr_blocks":["list","string"],"description":"string","from_port":"number","ipv6_cidr_blocks":["list","string"],"prefix_list_ids":["list","string"],"protocol":"string","security_groups":["set","string"],"self":"bool","to_port":"number"}]]` | optional, computed/defaultable | See provider docs |
| `name` | `"string"` | optional, computed/defaultable | See provider docs |
| `name_prefix` | `"string"` | optional, computed/defaultable | See provider docs |
| `owner_id` | `"string"` | computed-only | See provider docs |
| `revoke_rules_on_delete` | `"bool"` | optional | See provider docs |
| `tags` | `["map","string"]` | optional | See provider docs |
| `tags_all` | `["map","string"]` | optional, computed/defaultable | See provider docs |
| `vpc_id` | `"string"` | optional, computed/defaultable | See provider docs |
| `timeouts` | nested block | single; min=0; max=unspecified | Consult provider docs for interactions |
| `timeouts.create` | `"string"` | optional | See provider docs |
| `timeouts.delete` | `"string"` | optional | See provider docs |
