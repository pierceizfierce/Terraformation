# azurerm_key_vault: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `access_policy` | `["list",["object",{"application_id":"string","certificate_permissions":["list","string"],"key_permissions":["list","string"],"object_id":"string","secret_permissions":["list","string"],"storage_permissions":["list","string"],"tenant_id":"string"}]]` | optional, computed/defaultable | See provider docs |
| `enable_rbac_authorization` | `"bool"` | optional, computed/defaultable, deprecated | See provider docs |
| `enabled_for_deployment` | `"bool"` | optional | See provider docs |
| `enabled_for_disk_encryption` | `"bool"` | optional | See provider docs |
| `enabled_for_template_deployment` | `"bool"` | optional | See provider docs |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `location` | `"string"` | required | See provider docs |
| `name` | `"string"` | required | See provider docs |
| `public_network_access_enabled` | `"bool"` | optional | See provider docs |
| `purge_protection_enabled` | `"bool"` | optional | See provider docs |
| `rbac_authorization_enabled` | `"bool"` | optional, computed/defaultable | See provider docs |
| `resource_group_name` | `"string"` | required | See provider docs |
| `sku_name` | `"string"` | required | See provider docs |
| `soft_delete_retention_days` | `"number"` | optional | See provider docs |
| `tags` | `["map","string"]` | optional | See provider docs |
| `tenant_id` | `"string"` | required | See provider docs |
| `vault_uri` | `"string"` | computed-only | See provider docs |
| `contact` | nested block | set; min=0; max=unspecified | Consult provider docs for interactions |
| `contact.email` | `"string"` | required | See provider docs |
| `contact.name` | `"string"` | optional | See provider docs |
| `contact.phone` | `"string"` | optional | See provider docs |
| `network_acls` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `network_acls.bypass` | `"string"` | required | See provider docs |
| `network_acls.default_action` | `"string"` | required | See provider docs |
| `network_acls.ip_rules` | `["set","string"]` | optional | See provider docs |
| `network_acls.virtual_network_subnet_ids` | `["set","string"]` | optional | See provider docs |
| `timeouts` | nested block | single; min=0; max=unspecified | Consult provider docs for interactions |
| `timeouts.create` | `"string"` | optional | See provider docs |
| `timeouts.delete` | `"string"` | optional | See provider docs |
| `timeouts.read` | `"string"` | optional | See provider docs |
| `timeouts.update` | `"string"` | optional | See provider docs |
