# google_service_account: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `account_id` | `"string"` | required | The account id that is used to generate the service account email address and a stable unique id. It is unique within a project, must be 6-30 characters long, and match the regular expression [a-z]([-a-z0-9]*[a-z0-9]) to comply with RFC1035. Changing this forces a new service account to be created. |
| `create_ignore_already_exists` | `"bool"` | optional | If set to true, skip service account creation if a service account with the same email already exists. |
| `description` | `"string"` | optional | A text description of the service account. Must be less than or equal to 256 UTF-8 bytes. |
| `disabled` | `"bool"` | optional | Whether the service account is disabled. Defaults to false |
| `display_name` | `"string"` | optional | The display name for the service account. Can be updated without creating a new resource. |
| `email` | `"string"` | computed-only | The e-mail address of the service account. This value should be referenced from any google_iam_policy data sources that would grant the service account privileges. |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `member` | `"string"` | computed-only | The Identity of the service account in the form 'serviceAccount:{email}'. This value is often used to refer to the service account in order to grant IAM permissions. |
| `name` | `"string"` | computed-only | The fully-qualified name of the service account. |
| `project` | `"string"` | optional, computed/defaultable | The ID of the project that the service account will be created in. Defaults to the provider project configuration. |
| `unique_id` | `"string"` | computed-only | The unique id of the service account. |
| `timeouts` | nested block | single; min=0; max=unspecified | Consult provider docs for interactions |
| `timeouts.create` | `"string"` | optional | See provider docs |
