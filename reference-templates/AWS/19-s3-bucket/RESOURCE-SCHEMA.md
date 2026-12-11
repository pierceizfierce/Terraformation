# aws_s3_bucket: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `acceleration_status` | `"string"` | optional, computed/defaultable, deprecated | See provider docs |
| `acl` | `"string"` | optional, computed/defaultable, deprecated | See provider docs |
| `arn` | `"string"` | computed-only | See provider docs |
| `bucket` | `"string"` | optional, computed/defaultable | See provider docs |
| `bucket_domain_name` | `"string"` | computed-only | See provider docs |
| `bucket_prefix` | `"string"` | optional, computed/defaultable | See provider docs |
| `bucket_regional_domain_name` | `"string"` | computed-only | See provider docs |
| `force_destroy` | `"bool"` | optional | See provider docs |
| `hosted_zone_id` | `"string"` | computed-only | See provider docs |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `object_lock_enabled` | `"bool"` | optional, computed/defaultable | See provider docs |
| `policy` | `"string"` | optional, computed/defaultable, deprecated | See provider docs |
| `region` | `"string"` | computed-only | See provider docs |
| `request_payer` | `"string"` | optional, computed/defaultable, deprecated | See provider docs |
| `tags` | `["map","string"]` | optional | See provider docs |
| `tags_all` | `["map","string"]` | optional, computed/defaultable | See provider docs |
| `website_domain` | `"string"` | computed-only, deprecated | See provider docs |
| `website_endpoint` | `"string"` | computed-only, deprecated | See provider docs |
| `cors_rule` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `cors_rule.allowed_headers` | `["list","string"]` | optional | See provider docs |
| `cors_rule.allowed_methods` | `["list","string"]` | required | See provider docs |
| `cors_rule.allowed_origins` | `["list","string"]` | required | See provider docs |
| `cors_rule.expose_headers` | `["list","string"]` | optional | See provider docs |
| `cors_rule.max_age_seconds` | `"number"` | optional | See provider docs |
| `grant` | nested block | set; min=0; max=unspecified | Consult provider docs for interactions |
| `grant.id` | `"string"` | optional | See provider docs |
| `grant.permissions` | `["set","string"]` | required | See provider docs |
| `grant.type` | `"string"` | required | See provider docs |
| `grant.uri` | `"string"` | optional | See provider docs |
| `lifecycle_rule` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `lifecycle_rule.abort_incomplete_multipart_upload_days` | `"number"` | optional | See provider docs |
| `lifecycle_rule.enabled` | `"bool"` | required | See provider docs |
| `lifecycle_rule.id` | `"string"` | optional, computed/defaultable | See provider docs |
| `lifecycle_rule.prefix` | `"string"` | optional | See provider docs |
| `lifecycle_rule.tags` | `["map","string"]` | optional | See provider docs |
| `lifecycle_rule.expiration` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `lifecycle_rule.expiration.date` | `"string"` | optional | See provider docs |
| `lifecycle_rule.expiration.days` | `"number"` | optional | See provider docs |
| `lifecycle_rule.expiration.expired_object_delete_marker` | `"bool"` | optional | See provider docs |
| `lifecycle_rule.noncurrent_version_expiration` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `lifecycle_rule.noncurrent_version_expiration.days` | `"number"` | optional | See provider docs |
| `lifecycle_rule.noncurrent_version_transition` | nested block | set; min=0; max=unspecified | Consult provider docs for interactions |
| `lifecycle_rule.noncurrent_version_transition.days` | `"number"` | optional | See provider docs |
| `lifecycle_rule.noncurrent_version_transition.storage_class` | `"string"` | required | See provider docs |
| `lifecycle_rule.transition` | nested block | set; min=0; max=unspecified | Consult provider docs for interactions |
| `lifecycle_rule.transition.date` | `"string"` | optional | See provider docs |
| `lifecycle_rule.transition.days` | `"number"` | optional | See provider docs |
| `lifecycle_rule.transition.storage_class` | `"string"` | required | See provider docs |
| `logging` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `logging.target_bucket` | `"string"` | required | See provider docs |
| `logging.target_prefix` | `"string"` | optional | See provider docs |
| `object_lock_configuration` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `object_lock_configuration.object_lock_enabled` | `"string"` | optional, deprecated | See provider docs |
| `object_lock_configuration.rule` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `object_lock_configuration.rule.default_retention` | nested block | list; min=1; max=1 | Consult provider docs for interactions |
| `object_lock_configuration.rule.default_retention.days` | `"number"` | optional | See provider docs |
| `object_lock_configuration.rule.default_retention.mode` | `"string"` | required | See provider docs |
| `object_lock_configuration.rule.default_retention.years` | `"number"` | optional | See provider docs |
| `replication_configuration` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `replication_configuration.role` | `"string"` | required | See provider docs |
| `replication_configuration.rules` | nested block | set; min=1; max=unspecified | Consult provider docs for interactions |
| `replication_configuration.rules.delete_marker_replication_status` | `"string"` | optional | See provider docs |
| `replication_configuration.rules.id` | `"string"` | optional | See provider docs |
| `replication_configuration.rules.prefix` | `"string"` | optional | See provider docs |
| `replication_configuration.rules.priority` | `"number"` | optional | See provider docs |
| `replication_configuration.rules.status` | `"string"` | required | See provider docs |
| `replication_configuration.rules.destination` | nested block | list; min=1; max=1 | Consult provider docs for interactions |
| `replication_configuration.rules.destination.account_id` | `"string"` | optional | See provider docs |
| `replication_configuration.rules.destination.bucket` | `"string"` | required | See provider docs |
| `replication_configuration.rules.destination.replica_kms_key_id` | `"string"` | optional | See provider docs |
| `replication_configuration.rules.destination.storage_class` | `"string"` | optional | See provider docs |
| `replication_configuration.rules.destination.access_control_translation` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `replication_configuration.rules.destination.access_control_translation.owner` | `"string"` | required | See provider docs |
| `replication_configuration.rules.destination.metrics` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `replication_configuration.rules.destination.metrics.minutes` | `"number"` | optional | See provider docs |
| `replication_configuration.rules.destination.metrics.status` | `"string"` | optional | See provider docs |
| `replication_configuration.rules.destination.replication_time` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `replication_configuration.rules.destination.replication_time.minutes` | `"number"` | optional | See provider docs |
| `replication_configuration.rules.destination.replication_time.status` | `"string"` | optional | See provider docs |
| `replication_configuration.rules.filter` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `replication_configuration.rules.filter.prefix` | `"string"` | optional | See provider docs |
| `replication_configuration.rules.filter.tags` | `["map","string"]` | optional | See provider docs |
| `replication_configuration.rules.source_selection_criteria` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `replication_configuration.rules.source_selection_criteria.sse_kms_encrypted_objects` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `replication_configuration.rules.source_selection_criteria.sse_kms_encrypted_objects.enabled` | `"bool"` | required | See provider docs |
| `server_side_encryption_configuration` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `server_side_encryption_configuration.rule` | nested block | list; min=1; max=1 | Consult provider docs for interactions |
| `server_side_encryption_configuration.rule.bucket_key_enabled` | `"bool"` | optional | See provider docs |
| `server_side_encryption_configuration.rule.apply_server_side_encryption_by_default` | nested block | list; min=1; max=1 | Consult provider docs for interactions |
| `server_side_encryption_configuration.rule.apply_server_side_encryption_by_default.kms_master_key_id` | `"string"` | optional | See provider docs |
| `server_side_encryption_configuration.rule.apply_server_side_encryption_by_default.sse_algorithm` | `"string"` | required | See provider docs |
| `timeouts` | nested block | single; min=0; max=unspecified | Consult provider docs for interactions |
| `timeouts.create` | `"string"` | optional | See provider docs |
| `timeouts.delete` | `"string"` | optional | See provider docs |
| `timeouts.read` | `"string"` | optional | See provider docs |
| `timeouts.update` | `"string"` | optional | See provider docs |
| `versioning` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `versioning.enabled` | `"bool"` | optional | See provider docs |
| `versioning.mfa_delete` | `"bool"` | optional | See provider docs |
| `website` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `website.error_document` | `"string"` | optional | See provider docs |
| `website.index_document` | `"string"` | optional | See provider docs |
| `website.redirect_all_requests_to` | `"string"` | optional | See provider docs |
| `website.routing_rules` | `"string"` | optional | See provider docs |
