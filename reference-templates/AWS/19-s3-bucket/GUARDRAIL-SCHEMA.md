# S3 guardrail schemas

Complete attributes from pinned AWS provider for each resource in guardrails.tf. Required/optional/computed flags are schema indications, not cross-field rules.

## aws_s3_bucket_public_access_block

[Official resource docs](https://registry.terraform.io/providers/hashicorp/aws/5.100.0/docs/resources/s3_bucket_public_access_block)

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `block_public_acls` | `"bool"` | optional |  |
| `block_public_policy` | `"bool"` | optional |  |
| `bucket` | `"string"` | required |  |
| `id` | `"string"` | optional |  |
| `ignore_public_acls` | `"bool"` | optional |  |
| `restrict_public_buckets` | `"bool"` | optional |  |

## aws_s3_bucket_ownership_controls

[Official resource docs](https://registry.terraform.io/providers/hashicorp/aws/5.100.0/docs/resources/s3_bucket_ownership_controls)

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `bucket` | `"string"` | required |  |
| `id` | `"string"` | optional |  |
| `rule` | nested block | list | See official docs |
| `rule.object_ownership` | `"string"` | required |  |

## aws_s3_bucket_versioning

[Official resource docs](https://registry.terraform.io/providers/hashicorp/aws/5.100.0/docs/resources/s3_bucket_versioning)

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `bucket` | `"string"` | required |  |
| `expected_bucket_owner` | `"string"` | optional |  |
| `id` | `"string"` | optional |  |
| `mfa` | `"string"` | optional |  |
| `versioning_configuration` | nested block | list | See official docs |
| `versioning_configuration.mfa_delete` | `"string"` | optional |  |
| `versioning_configuration.status` | `"string"` | required |  |

## aws_s3_bucket_server_side_encryption_configuration

[Official resource docs](https://registry.terraform.io/providers/hashicorp/aws/5.100.0/docs/resources/s3_bucket_server_side_encryption_configuration)

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `bucket` | `"string"` | required |  |
| `expected_bucket_owner` | `"string"` | optional |  |
| `id` | `"string"` | optional |  |
| `rule` | nested block | set | See official docs |
| `rule.bucket_key_enabled` | `"bool"` | optional |  |
| `rule.apply_server_side_encryption_by_default` | nested block | list | See official docs |
| `rule.apply_server_side_encryption_by_default.kms_master_key_id` | `"string"` | optional |  |
| `rule.apply_server_side_encryption_by_default.sse_algorithm` | `"string"` | required |  |
