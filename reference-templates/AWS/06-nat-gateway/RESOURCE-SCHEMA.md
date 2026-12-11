# aws_nat_gateway: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `allocation_id` | `"string"` | optional | See provider docs |
| `association_id` | `"string"` | computed-only | See provider docs |
| `connectivity_type` | `"string"` | optional | See provider docs |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `network_interface_id` | `"string"` | computed-only | See provider docs |
| `private_ip` | `"string"` | optional, computed/defaultable | See provider docs |
| `public_ip` | `"string"` | computed-only | See provider docs |
| `secondary_allocation_ids` | `["set","string"]` | optional | See provider docs |
| `secondary_private_ip_address_count` | `"number"` | optional, computed/defaultable | See provider docs |
| `secondary_private_ip_addresses` | `["set","string"]` | optional, computed/defaultable | See provider docs |
| `subnet_id` | `"string"` | required | See provider docs |
| `tags` | `["map","string"]` | optional | See provider docs |
| `tags_all` | `["map","string"]` | optional, computed/defaultable | See provider docs |
| `timeouts` | nested block | single; min=0; max=unspecified | Consult provider docs for interactions |
| `timeouts.create` | `"string"` | optional | See provider docs |
| `timeouts.delete` | `"string"` | optional | See provider docs |
| `timeouts.update` | `"string"` | optional | See provider docs |
