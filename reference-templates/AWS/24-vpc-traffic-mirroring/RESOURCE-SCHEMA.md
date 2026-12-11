# aws_ec2_traffic_mirror_session: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `arn` | `"string"` | computed-only | See provider docs |
| `description` | `"string"` | optional | See provider docs |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `network_interface_id` | `"string"` | required | See provider docs |
| `owner_id` | `"string"` | computed-only | See provider docs |
| `packet_length` | `"number"` | optional, computed/defaultable | See provider docs |
| `session_number` | `"number"` | required | See provider docs |
| `tags` | `["map","string"]` | optional | See provider docs |
| `tags_all` | `["map","string"]` | optional, computed/defaultable | See provider docs |
| `traffic_mirror_filter_id` | `"string"` | required | See provider docs |
| `traffic_mirror_target_id` | `"string"` | required | See provider docs |
| `virtual_network_id` | `"number"` | optional, computed/defaultable | See provider docs |
