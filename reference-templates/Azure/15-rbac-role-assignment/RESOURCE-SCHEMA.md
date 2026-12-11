# azurerm_role_assignment: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `condition` | `"string"` | optional | See provider docs |
| `condition_version` | `"string"` | optional, computed/defaultable | See provider docs |
| `delegated_managed_identity_resource_id` | `"string"` | optional | See provider docs |
| `description` | `"string"` | optional | See provider docs |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `name` | `"string"` | optional, computed/defaultable | See provider docs |
| `principal_id` | `"string"` | required | See provider docs |
| `principal_type` | `"string"` | optional, computed/defaultable | See provider docs |
| `role_definition_id` | `"string"` | optional, computed/defaultable | See provider docs |
| `role_definition_name` | `"string"` | optional, computed/defaultable | See provider docs |
| `scope` | `"string"` | required | See provider docs |
| `skip_service_principal_aad_check` | `"bool"` | optional, computed/defaultable | See provider docs |
| `timeouts` | nested block | single; min=0; max=unspecified | Consult provider docs for interactions |
| `timeouts.create` | `"string"` | optional | See provider docs |
| `timeouts.delete` | `"string"` | optional | See provider docs |
| `timeouts.read` | `"string"` | optional | See provider docs |
