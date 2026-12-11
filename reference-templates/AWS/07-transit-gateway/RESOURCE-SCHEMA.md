# aws_ec2_transit_gateway: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `amazon_side_asn` | `"number"` | optional | See provider docs |
| `arn` | `"string"` | computed-only | See provider docs |
| `association_default_route_table_id` | `"string"` | computed-only | See provider docs |
| `auto_accept_shared_attachments` | `"string"` | optional | See provider docs |
| `default_route_table_association` | `"string"` | optional | See provider docs |
| `default_route_table_propagation` | `"string"` | optional | See provider docs |
| `description` | `"string"` | optional | See provider docs |
| `dns_support` | `"string"` | optional | See provider docs |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `multicast_support` | `"string"` | optional | See provider docs |
| `owner_id` | `"string"` | computed-only | See provider docs |
| `propagation_default_route_table_id` | `"string"` | computed-only | See provider docs |
| `security_group_referencing_support` | `"string"` | optional | See provider docs |
| `tags` | `["map","string"]` | optional | See provider docs |
| `tags_all` | `["map","string"]` | optional, computed/defaultable | See provider docs |
| `transit_gateway_cidr_blocks` | `["set","string"]` | optional | See provider docs |
| `vpn_ecmp_support` | `"string"` | optional | See provider docs |
| `timeouts` | nested block | single; min=0; max=unspecified | Consult provider docs for interactions |
| `timeouts.create` | `"string"` | optional | See provider docs |
| `timeouts.delete` | `"string"` | optional | See provider docs |
| `timeouts.update` | `"string"` | optional | See provider docs |
