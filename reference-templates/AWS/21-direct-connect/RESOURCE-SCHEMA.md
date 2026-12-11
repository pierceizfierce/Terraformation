# aws_dx_connection: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `arn` | `"string"` | computed-only | See provider docs |
| `aws_device` | `"string"` | computed-only | See provider docs |
| `bandwidth` | `"string"` | required | See provider docs |
| `encryption_mode` | `"string"` | optional, computed/defaultable | See provider docs |
| `has_logical_redundancy` | `"string"` | computed-only | See provider docs |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `jumbo_frame_capable` | `"bool"` | computed-only | See provider docs |
| `location` | `"string"` | required | See provider docs |
| `macsec_capable` | `"bool"` | computed-only | See provider docs |
| `name` | `"string"` | required | See provider docs |
| `owner_account_id` | `"string"` | computed-only | See provider docs |
| `partner_name` | `"string"` | computed-only | See provider docs |
| `port_encryption_status` | `"string"` | computed-only | See provider docs |
| `provider_name` | `"string"` | optional, computed/defaultable | See provider docs |
| `request_macsec` | `"bool"` | optional | See provider docs |
| `skip_destroy` | `"bool"` | optional | See provider docs |
| `tags` | `["map","string"]` | optional | See provider docs |
| `tags_all` | `["map","string"]` | optional, computed/defaultable | See provider docs |
| `vlan_id` | `"number"` | computed-only | See provider docs |
