# aws_vpc_peering_connection: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `accept_status` | `"string"` | computed-only | See provider docs |
| `auto_accept` | `"bool"` | optional | See provider docs |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `peer_owner_id` | `"string"` | optional, computed/defaultable | See provider docs |
| `peer_region` | `"string"` | optional, computed/defaultable | See provider docs |
| `peer_vpc_id` | `"string"` | required | See provider docs |
| `tags` | `["map","string"]` | optional | See provider docs |
| `tags_all` | `["map","string"]` | optional, computed/defaultable | See provider docs |
| `vpc_id` | `"string"` | required | See provider docs |
| `accepter` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `accepter.allow_remote_vpc_dns_resolution` | `"bool"` | optional | See provider docs |
| `requester` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `requester.allow_remote_vpc_dns_resolution` | `"bool"` | optional | See provider docs |
| `timeouts` | nested block | single; min=0; max=unspecified | Consult provider docs for interactions |
| `timeouts.create` | `"string"` | optional | See provider docs |
| `timeouts.delete` | `"string"` | optional | See provider docs |
| `timeouts.update` | `"string"` | optional | See provider docs |
