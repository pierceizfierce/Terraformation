# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# acceleration_status: "string" â€” optional, computed/defaultable, deprecated.
# acl: "string" â€” optional, computed/defaultable, deprecated.
# arn: "string" â€” computed-only.
# bucket: "string" â€” optional, computed/defaultable.
# bucket_domain_name: "string" â€” computed-only.
# bucket_prefix: "string" â€” optional, computed/defaultable.
# bucket_regional_domain_name: "string" â€” computed-only.
# force_destroy: "bool" â€” optional.
# hosted_zone_id: "string" â€” computed-only.
# id: "string" â€” optional, computed/defaultable.
# object_lock_enabled: "bool" â€” optional, computed/defaultable.
# policy: "string" â€” optional, computed/defaultable, deprecated.
# region: "string" â€” computed-only.
# request_payer: "string" â€” optional, computed/defaultable, deprecated.
# tags: ["map","string"] â€” optional.
# tags_all: ["map","string"] â€” optional, computed/defaultable.
# website_domain: "string" â€” computed-only, deprecated.
# website_endpoint: "string" â€” computed-only, deprecated.
# cors_rule { ... } â€” nested block (list; min=0; max=unspecified)
# cors_rule.allowed_headers: ["list","string"] â€” optional.
# cors_rule.allowed_methods: ["list","string"] â€” required.
# cors_rule.allowed_origins: ["list","string"] â€” required.
# cors_rule.expose_headers: ["list","string"] â€” optional.
# cors_rule.max_age_seconds: "number" â€” optional.
# grant { ... } â€” nested block (set; min=0; max=unspecified)
# grant.id: "string" â€” optional.
# grant.permissions: ["set","string"] â€” required.
# grant.type: "string" â€” required.
# grant.uri: "string" â€” optional.
# lifecycle_rule { ... } â€” nested block (list; min=0; max=unspecified)
# lifecycle_rule.abort_incomplete_multipart_upload_days: "number" â€” optional.
# lifecycle_rule.enabled: "bool" â€” required.
# lifecycle_rule.id: "string" â€” optional, computed/defaultable.
# lifecycle_rule.prefix: "string" â€” optional.
# lifecycle_rule.tags: ["map","string"] â€” optional.
# lifecycle_rule.expiration { ... } â€” nested block (list; min=0; max=1)
# lifecycle_rule.expiration.date: "string" â€” optional.
# lifecycle_rule.expiration.days: "number" â€” optional.
# lifecycle_rule.expiration.expired_object_delete_marker: "bool" â€” optional.
# lifecycle_rule.noncurrent_version_expiration { ... } â€” nested block (list; min=0; max=1)
# lifecycle_rule.noncurrent_version_expiration.days: "number" â€” optional.
# lifecycle_rule.noncurrent_version_transition { ... } â€” nested block (set; min=0; max=unspecified)
# lifecycle_rule.noncurrent_version_transition.days: "number" â€” optional.
# lifecycle_rule.noncurrent_version_transition.storage_class: "string" â€” required.
# lifecycle_rule.transition { ... } â€” nested block (set; min=0; max=unspecified)
# lifecycle_rule.transition.date: "string" â€” optional.
# lifecycle_rule.transition.days: "number" â€” optional.
# lifecycle_rule.transition.storage_class: "string" â€” required.
# logging { ... } â€” nested block (list; min=0; max=1)
# logging.target_bucket: "string" â€” required.
# logging.target_prefix: "string" â€” optional.
# object_lock_configuration { ... } â€” nested block (list; min=0; max=1)
# object_lock_configuration.object_lock_enabled: "string" â€” optional, deprecated.
# object_lock_configuration.rule { ... } â€” nested block (list; min=0; max=1)
# object_lock_configuration.rule.default_retention { ... } â€” nested block (list; min=1; max=1)
# object_lock_configuration.rule.default_retention.days: "number" â€” optional.
# object_lock_configuration.rule.default_retention.mode: "string" â€” required.
# object_lock_configuration.rule.default_retention.years: "number" â€” optional.
# replication_configuration { ... } â€” nested block (list; min=0; max=1)
# replication_configuration.role: "string" â€” required.
# replication_configuration.rules { ... } â€” nested block (set; min=1; max=unspecified)
# replication_configuration.rules.delete_marker_replication_status: "string" â€” optional.
# replication_configuration.rules.id: "string" â€” optional.
# replication_configuration.rules.prefix: "string" â€” optional.
# replication_configuration.rules.priority: "number" â€” optional.
# replication_configuration.rules.status: "string" â€” required.
# replication_configuration.rules.destination { ... } â€” nested block (list; min=1; max=1)
# replication_configuration.rules.destination.account_id: "string" â€” optional.
# replication_configuration.rules.destination.bucket: "string" â€” required.
# replication_configuration.rules.destination.replica_kms_key_id: "string" â€” optional.
# replication_configuration.rules.destination.storage_class: "string" â€” optional.
# replication_configuration.rules.destination.access_control_translation { ... } â€” nested block (list; min=0; max=1)
# replication_configuration.rules.destination.access_control_translation.owner: "string" â€” required.
# replication_configuration.rules.destination.metrics { ... } â€” nested block (list; min=0; max=1)
# replication_configuration.rules.destination.metrics.minutes: "number" â€” optional.
# replication_configuration.rules.destination.metrics.status: "string" â€” optional.
# replication_configuration.rules.destination.replication_time { ... } â€” nested block (list; min=0; max=1)
# replication_configuration.rules.destination.replication_time.minutes: "number" â€” optional.
# replication_configuration.rules.destination.replication_time.status: "string" â€” optional.
# replication_configuration.rules.filter { ... } â€” nested block (list; min=0; max=1)
# replication_configuration.rules.filter.prefix: "string" â€” optional.
# replication_configuration.rules.filter.tags: ["map","string"] â€” optional.
# replication_configuration.rules.source_selection_criteria { ... } â€” nested block (list; min=0; max=1)
# replication_configuration.rules.source_selection_criteria.sse_kms_encrypted_objects { ... } â€” nested block (list; min=0; max=1)
# replication_configuration.rules.source_selection_criteria.sse_kms_encrypted_objects.enabled: "bool" â€” required.
# server_side_encryption_configuration { ... } â€” nested block (list; min=0; max=1)
# server_side_encryption_configuration.rule { ... } â€” nested block (list; min=1; max=1)
# server_side_encryption_configuration.rule.bucket_key_enabled: "bool" â€” optional.
# server_side_encryption_configuration.rule.apply_server_side_encryption_by_default { ... } â€” nested block (list; min=1; max=1)
# server_side_encryption_configuration.rule.apply_server_side_encryption_by_default.kms_master_key_id: "string" â€” optional.
# server_side_encryption_configuration.rule.apply_server_side_encryption_by_default.sse_algorithm: "string" â€” required.
# timeouts { ... } â€” nested block (single; min=0; max=unspecified)
# timeouts.create: "string" â€” optional.
# timeouts.delete: "string" â€” optional.
# timeouts.read: "string" â€” optional.
# timeouts.update: "string" â€” optional.
# versioning { ... } â€” nested block (list; min=0; max=1)
# versioning.enabled: "bool" â€” optional.
# versioning.mfa_delete: "bool" â€” optional.
# website { ... } â€” nested block (list; min=0; max=1)
# website.error_document: "string" â€” optional.
# website.index_document: "string" â€” optional.
# website.redirect_all_requests_to: "string" â€” optional.
# website.routing_rules: "string" â€” optional.
