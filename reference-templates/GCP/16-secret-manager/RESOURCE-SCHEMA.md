# google_secret_manager_secret: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `annotations` | `["map","string"]` | optional | Custom metadata about the secret. Annotations are distinct from various forms of labels. Annotations exist to allow client tools to store their own state information without requiring a database. Annotation keys must be between 1 and 63 characters long, have a UTF-8 encoding of maximum 128 bytes, begin and end with an alphanumeric character ([a-z0-9A-Z]), and may have dashes (-), underscores (_), dots (.), and alphanumerics in between these symbols. The total size of annotation keys and values must be less than 16KiB. An object containing a list of "key": value pairs. Example: { "name": "wrench", "mass": "1.3kg", "count": "3" }. **Note**: This field is non-authoritative, and will only manage the annotations present in your configuration. Please refer to the field 'effective_annotations' for all of the annotations present on the resource. |
| `create_time` | `"string"` | computed-only | The time at which the Secret was created. |
| `deletion_protection` | `"bool"` | optional | Whether Terraform will be prevented from destroying the secret. Defaults to false. When the field is set to true in Terraform state, a 'terraform apply' or 'terraform destroy' that would delete the secret will fail. |
| `effective_annotations` | `["map","string"]` | computed-only | All of annotations (key/value pairs) present on the resource in GCP, including the annotations configured through Terraform, other clients and services. |
| `effective_labels` | `["map","string"]` | computed-only | All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Terraform, other clients and services. |
| `expire_time` | `"string"` | optional, computed/defaultable | Timestamp in UTC when the Secret is scheduled to expire. This is always provided on output, regardless of what was sent on input. A timestamp in RFC3339 UTC "Zulu" format, with nanosecond resolution and up to nine fractional digits. Examples: "2014-10-02T15:01:23Z" and "2014-10-02T15:01:23.045123456Z". Only one of 'expire_time' or 'ttl' can be provided. |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `labels` | `["map","string"]` | optional | The labels assigned to this Secret. Label keys must be between 1 and 63 characters long, have a UTF-8 encoding of maximum 128 bytes, and must conform to the following PCRE regular expression: [\p{Ll}\p{Lo}][\p{Ll}\p{Lo}\p{N}_-]{0,62} Label values must be between 0 and 63 characters long, have a UTF-8 encoding of maximum 128 bytes, and must conform to the following PCRE regular expression: [\p{Ll}\p{Lo}\p{N}_-]{0,63} No more than 64 labels can be assigned to a given resource. An object containing a list of "key": value pairs. Example: { "name": "wrench", "mass": "1.3kg", "count": "3" }. **Note**: This field is non-authoritative, and will only manage the labels present in your configuration. Please refer to the field 'effective_labels' for all of the labels present on the resource. |
| `name` | `"string"` | computed-only | The resource name of the Secret. Format: 'projects/{{project}}/secrets/{{secret_id}}' |
| `project` | `"string"` | optional, computed/defaultable | See provider docs |
| `secret_id` | `"string"` | required | This must be unique within the project. |
| `tags` | `["map","string"]` | optional | A map of resource manager tags. Resource manager tag keys and values have the same definition as resource manager tags. Keys must be in the format tagKeys/{tag_key_id}, and values are in the format tagValues/{tag_value_id}. |
| `terraform_labels` | `["map","string"]` | computed-only | The combination of labels configured directly on the resource and default labels configured on the provider. |
| `ttl` | `"string"` | optional | The TTL for the Secret. A duration in seconds with up to nine fractional digits, terminated by 's'. Example: "3.5s". Only one of 'ttl' or 'expire_time' can be provided. |
| `version_aliases` | `["map","string"]` | optional | Mapping from version alias to version name. A version alias is a string with a maximum length of 63 characters and can contain uppercase and lowercase letters, numerals, and the hyphen (-) and underscore ('_') characters. An alias string must start with a letter and cannot be the string 'latest' or 'NEW'. No more than 50 aliases can be assigned to a given secret. An object containing a list of "key": value pairs. Example: { "name": "wrench", "mass": "1.3kg", "count": "3" }. |
| `version_destroy_ttl` | `"string"` | optional | Secret Version TTL after destruction request. This is a part of the delayed delete feature on Secret Version. For secret with versionDestroyTtl>0, version destruction doesn't happen immediately on calling destroy instead the version goes to a disabled state and the actual destruction happens after this TTL expires. |
| `replication` | nested block | list; min=1; max=1 | Consult provider docs for interactions |
| `replication.auto` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `replication.auto.customer_managed_encryption` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `replication.auto.customer_managed_encryption.kms_key_name` | `"string"` | required | The resource name of the Cloud KMS CryptoKey used to encrypt secret payloads. |
| `replication.user_managed` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `replication.user_managed.replicas` | nested block | list; min=1; max=unspecified | Consult provider docs for interactions |
| `replication.user_managed.replicas.location` | `"string"` | required | The canonical IDs of the location to replicate data. For example: "us-east1". |
| `replication.user_managed.replicas.customer_managed_encryption` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `replication.user_managed.replicas.customer_managed_encryption.kms_key_name` | `"string"` | required | Describes the Cloud KMS encryption key that will be used to protect destination secret. |
| `rotation` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `rotation.next_rotation_time` | `"string"` | optional | Timestamp in UTC at which the Secret is scheduled to rotate. A timestamp in RFC3339 UTC "Zulu" format, with nanosecond resolution and up to nine fractional digits. Examples: "2014-10-02T15:01:23Z" and "2014-10-02T15:01:23.045123456Z". |
| `rotation.rotation_period` | `"string"` | optional | The Duration between rotation notifications. Must be in seconds and at least 3600s (1h) and at most 3153600000s (100 years). If rotationPeriod is set, 'next_rotation_time' must be set. 'next_rotation_time' will be advanced by this period when the service automatically sends rotation notifications. |
| `timeouts` | nested block | single; min=0; max=unspecified | Consult provider docs for interactions |
| `timeouts.create` | `"string"` | optional | See provider docs |
| `timeouts.delete` | `"string"` | optional | See provider docs |
| `timeouts.update` | `"string"` | optional | See provider docs |
| `topics` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `topics.name` | `"string"` | required | The resource name of the Pub/Sub topic that will be published to, in the following format: projects/*/topics/*. For publication to succeed, the Secret Manager Service Agent service account must have pubsub.publisher permissions on the topic. |
