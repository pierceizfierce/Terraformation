# google_compute_network_peering: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `export_custom_routes` | `"bool"` | optional | Whether to export the custom routes to the peer network. Defaults to false. |
| `export_subnet_routes_with_public_ip` | `"bool"` | optional | See provider docs |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `import_custom_routes` | `"bool"` | optional | Whether to export the custom routes from the peer network. Defaults to false. |
| `import_subnet_routes_with_public_ip` | `"bool"` | optional | See provider docs |
| `name` | `"string"` | required | Name of the peering. |
| `network` | `"string"` | required | The primary network of the peering. |
| `peer_network` | `"string"` | required | The peer network in the peering. The peer network may belong to a different project. |
| `stack_type` | `"string"` | optional | Which IP version(s) of traffic and routes are allowed to be imported or exported between peer networks. The default value is IPV4_ONLY. Possible values: ["IPV4_ONLY", "IPV4_IPV6"] |
| `state` | `"string"` | computed-only | State for the peering, either ACTIVE or INACTIVE. The peering is ACTIVE when there's a matching configuration in the peer network. |
| `state_details` | `"string"` | computed-only | Details about the current state of the peering. |
| `update_strategy` | `"string"` | optional | The update strategy determines the semantics for updates and deletes to the peering connection configuration. The default value is INDEPENDENT. Possible values: ["INDEPENDENT", "CONSENSUS"] |
| `timeouts` | nested block | single; min=0; max=unspecified | Consult provider docs for interactions |
| `timeouts.create` | `"string"` | optional | See provider docs |
| `timeouts.delete` | `"string"` | optional | See provider docs |
| `timeouts.update` | `"string"` | optional | See provider docs |
