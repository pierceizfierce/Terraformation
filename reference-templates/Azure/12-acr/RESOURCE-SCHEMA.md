# azurerm_container_registry: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `admin_enabled` | `"bool"` | optional | See provider docs |
| `admin_password` | `"string"` | computed-only, sensitive | See provider docs |
| `admin_username` | `"string"` | computed-only | See provider docs |
| `anonymous_pull_enabled` | `"bool"` | optional | See provider docs |
| `data_endpoint_enabled` | `"bool"` | optional | See provider docs |
| `data_endpoint_host_names` | `["set","string"]` | computed-only | See provider docs |
| `encryption` | `["list",["object",{"identity_client_id":"string","key_vault_key_id":"string"}]]` | optional, computed/defaultable | See provider docs |
| `export_policy_enabled` | `"bool"` | optional | See provider docs |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `location` | `"string"` | required | See provider docs |
| `login_server` | `"string"` | computed-only | See provider docs |
| `name` | `"string"` | required | See provider docs |
| `network_rule_bypass_option` | `"string"` | optional | See provider docs |
| `network_rule_set` | `["list",["object",{"default_action":"string","ip_rule":["set",["object",{"action":"string","ip_range":"string"}]]}]]` | optional, computed/defaultable | See provider docs |
| `public_network_access_enabled` | `"bool"` | optional | See provider docs |
| `quarantine_policy_enabled` | `"bool"` | optional | See provider docs |
| `resource_group_name` | `"string"` | required | See provider docs |
| `retention_policy_in_days` | `"number"` | optional | See provider docs |
| `sku` | `"string"` | required | See provider docs |
| `tags` | `["map","string"]` | optional | See provider docs |
| `trust_policy_enabled` | `"bool"` | optional | See provider docs |
| `zone_redundancy_enabled` | `"bool"` | optional | See provider docs |
| `georeplications` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `georeplications.location` | `"string"` | required | See provider docs |
| `georeplications.regional_endpoint_enabled` | `"bool"` | optional | See provider docs |
| `georeplications.tags` | `["map","string"]` | optional | See provider docs |
| `georeplications.zone_redundancy_enabled` | `"bool"` | optional | See provider docs |
| `identity` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `identity.identity_ids` | `["set","string"]` | optional | See provider docs |
| `identity.principal_id` | `"string"` | computed-only | See provider docs |
| `identity.tenant_id` | `"string"` | computed-only | See provider docs |
| `identity.type` | `"string"` | required | See provider docs |
| `timeouts` | nested block | single; min=0; max=unspecified | Consult provider docs for interactions |
| `timeouts.create` | `"string"` | optional | See provider docs |
| `timeouts.delete` | `"string"` | optional | See provider docs |
| `timeouts.read` | `"string"` | optional | See provider docs |
| `timeouts.update` | `"string"` | optional | See provider docs |
