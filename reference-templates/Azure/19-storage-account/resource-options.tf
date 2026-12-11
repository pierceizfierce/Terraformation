# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# access_tier: "string" â€” optional, computed/defaultable.
# account_kind: "string" â€” optional.
# account_replication_type: "string" â€” required.
# account_tier: "string" â€” required.
# allow_nested_items_to_be_public: "bool" â€” optional.
# allowed_copy_scope: "string" â€” optional.
# cross_tenant_replication_enabled: "bool" â€” optional.
# default_to_oauth_authentication: "bool" â€” optional.
# dns_endpoint_type: "string" â€” optional.
# edge_zone: "string" â€” optional.
# https_traffic_only_enabled: "bool" â€” optional.
# id: "string" â€” optional, computed/defaultable.
# infrastructure_encryption_enabled: "bool" â€” optional.
# is_hns_enabled: "bool" â€” optional.
# large_file_share_enabled: "bool" â€” optional, computed/defaultable.
# local_user_enabled: "bool" â€” optional.
# location: "string" â€” required.
# min_tls_version: "string" â€” optional.
# name: "string" â€” required.
# nfsv3_enabled: "bool" â€” optional.
# primary_access_key: "string" â€” computed-only, sensitive.
# primary_blob_connection_string: "string" â€” computed-only, sensitive.
# primary_blob_endpoint: "string" â€” computed-only.
# primary_blob_host: "string" â€” computed-only.
# primary_blob_internet_endpoint: "string" â€” computed-only.
# primary_blob_internet_host: "string" â€” computed-only.
# primary_blob_microsoft_endpoint: "string" â€” computed-only.
# primary_blob_microsoft_host: "string" â€” computed-only.
# primary_connection_string: "string" â€” computed-only, sensitive.
# primary_dfs_endpoint: "string" â€” computed-only.
# primary_dfs_host: "string" â€” computed-only.
# primary_dfs_internet_endpoint: "string" â€” computed-only.
# primary_dfs_internet_host: "string" â€” computed-only.
# primary_dfs_microsoft_endpoint: "string" â€” computed-only.
# primary_dfs_microsoft_host: "string" â€” computed-only.
# primary_file_endpoint: "string" â€” computed-only.
# primary_file_host: "string" â€” computed-only.
# primary_file_internet_endpoint: "string" â€” computed-only.
# primary_file_internet_host: "string" â€” computed-only.
# primary_file_microsoft_endpoint: "string" â€” computed-only.
# primary_file_microsoft_host: "string" â€” computed-only.
# primary_location: "string" â€” computed-only.
# primary_queue_endpoint: "string" â€” computed-only.
# primary_queue_host: "string" â€” computed-only.
# primary_queue_microsoft_endpoint: "string" â€” computed-only.
# primary_queue_microsoft_host: "string" â€” computed-only.
# primary_table_endpoint: "string" â€” computed-only.
# primary_table_host: "string" â€” computed-only.
# primary_table_microsoft_endpoint: "string" â€” computed-only.
# primary_table_microsoft_host: "string" â€” computed-only.
# primary_web_endpoint: "string" â€” computed-only.
# primary_web_host: "string" â€” computed-only.
# primary_web_internet_endpoint: "string" â€” computed-only.
# primary_web_internet_host: "string" â€” computed-only.
# primary_web_microsoft_endpoint: "string" â€” computed-only.
# primary_web_microsoft_host: "string" â€” computed-only.
# provisioned_billing_model_version: "string" â€” optional.
# public_network_access_enabled: "bool" â€” optional.
# queue_encryption_key_type: "string" â€” optional.
# resource_group_name: "string" â€” required.
# secondary_access_key: "string" â€” computed-only, sensitive.
# secondary_blob_connection_string: "string" â€” computed-only, sensitive.
# secondary_blob_endpoint: "string" â€” computed-only.
# secondary_blob_host: "string" â€” computed-only.
# secondary_blob_internet_endpoint: "string" â€” computed-only.
# secondary_blob_internet_host: "string" â€” computed-only.
# secondary_blob_microsoft_endpoint: "string" â€” computed-only.
# secondary_blob_microsoft_host: "string" â€” computed-only.
# secondary_connection_string: "string" â€” computed-only, sensitive.
# secondary_dfs_endpoint: "string" â€” computed-only.
# secondary_dfs_host: "string" â€” computed-only.
# secondary_dfs_internet_endpoint: "string" â€” computed-only.
# secondary_dfs_internet_host: "string" â€” computed-only.
# secondary_dfs_microsoft_endpoint: "string" â€” computed-only.
# secondary_dfs_microsoft_host: "string" â€” computed-only.
# secondary_file_endpoint: "string" â€” computed-only.
# secondary_file_host: "string" â€” computed-only.
# secondary_file_internet_endpoint: "string" â€” computed-only.
# secondary_file_internet_host: "string" â€” computed-only.
# secondary_file_microsoft_endpoint: "string" â€” computed-only.
# secondary_file_microsoft_host: "string" â€” computed-only.
# secondary_location: "string" â€” computed-only.
# secondary_queue_endpoint: "string" â€” computed-only.
# secondary_queue_host: "string" â€” computed-only.
# secondary_queue_microsoft_endpoint: "string" â€” computed-only.
# secondary_queue_microsoft_host: "string" â€” computed-only.
# secondary_table_endpoint: "string" â€” computed-only.
# secondary_table_host: "string" â€” computed-only.
# secondary_table_microsoft_endpoint: "string" â€” computed-only.
# secondary_table_microsoft_host: "string" â€” computed-only.
# secondary_web_endpoint: "string" â€” computed-only.
# secondary_web_host: "string" â€” computed-only.
# secondary_web_internet_endpoint: "string" â€” computed-only.
# secondary_web_internet_host: "string" â€” computed-only.
# secondary_web_microsoft_endpoint: "string" â€” computed-only.
# secondary_web_microsoft_host: "string" â€” computed-only.
# sftp_enabled: "bool" â€” optional.
# shared_access_key_enabled: "bool" â€” optional.
# table_encryption_key_type: "string" â€” optional.
# tags: ["map","string"] â€” optional.
# azure_files_authentication { ... } â€” nested block (list; min=0; max=1)
# azure_files_authentication.default_share_level_permission: "string" â€” optional.
# azure_files_authentication.directory_type: "string" â€” required.
# azure_files_authentication.active_directory { ... } â€” nested block (list; min=0; max=1)
# azure_files_authentication.active_directory.domain_guid: "string" â€” required.
# azure_files_authentication.active_directory.domain_name: "string" â€” required.
# azure_files_authentication.active_directory.domain_sid: "string" â€” optional.
# azure_files_authentication.active_directory.forest_name: "string" â€” optional.
# azure_files_authentication.active_directory.netbios_domain_name: "string" â€” optional.
# azure_files_authentication.active_directory.storage_sid: "string" â€” optional.
# blob_properties { ... } â€” nested block (list; min=0; max=1)
# blob_properties.change_feed_enabled: "bool" â€” optional.
# blob_properties.change_feed_retention_in_days: "number" â€” optional.
# blob_properties.default_service_version: "string" â€” optional, computed/defaultable.
# blob_properties.last_access_time_enabled: "bool" â€” optional.
# blob_properties.versioning_enabled: "bool" â€” optional.
# blob_properties.container_delete_retention_policy { ... } â€” nested block (list; min=0; max=1)
# blob_properties.container_delete_retention_policy.days: "number" â€” optional.
# blob_properties.cors_rule { ... } â€” nested block (list; min=0; max=5)
# blob_properties.cors_rule.allowed_headers: ["list","string"] â€” required.
# blob_properties.cors_rule.allowed_methods: ["list","string"] â€” required.
# blob_properties.cors_rule.allowed_origins: ["list","string"] â€” required.
# blob_properties.cors_rule.exposed_headers: ["list","string"] â€” required.
# blob_properties.cors_rule.max_age_in_seconds: "number" â€” required.
# blob_properties.delete_retention_policy { ... } â€” nested block (list; min=0; max=1)
# blob_properties.delete_retention_policy.days: "number" â€” optional.
# blob_properties.delete_retention_policy.permanent_delete_enabled: "bool" â€” optional.
# blob_properties.restore_policy { ... } â€” nested block (list; min=0; max=1)
# blob_properties.restore_policy.days: "number" â€” required.
# custom_domain { ... } â€” nested block (list; min=0; max=1)
# custom_domain.name: "string" â€” required.
# custom_domain.use_subdomain: "bool" â€” optional.
# customer_managed_key { ... } â€” nested block (list; min=0; max=1)
# customer_managed_key.key_vault_key_id: "string" â€” optional, computed/defaultable.
# customer_managed_key.managed_hsm_key_id: "string" â€” optional, computed/defaultable, deprecated.
# customer_managed_key.user_assigned_identity_id: "string" â€” required.
# identity { ... } â€” nested block (list; min=0; max=1)
# identity.identity_ids: ["set","string"] â€” optional.
# identity.principal_id: "string" â€” computed-only.
# identity.tenant_id: "string" â€” computed-only.
# identity.type: "string" â€” required.
# immutability_policy { ... } â€” nested block (list; min=0; max=1)
# immutability_policy.allow_protected_append_writes: "bool" â€” required.
# immutability_policy.period_since_creation_in_days: "number" â€” required.
# immutability_policy.state: "string" â€” required.
# network_rules { ... } â€” nested block (list; min=0; max=1)
# network_rules.bypass: ["set","string"] â€” optional, computed/defaultable.
# network_rules.default_action: "string" â€” required.
# network_rules.ip_rules: ["set","string"] â€” optional, computed/defaultable.
# network_rules.virtual_network_subnet_ids: ["set","string"] â€” optional, computed/defaultable.
# network_rules.private_link_access { ... } â€” nested block (list; min=0; max=unspecified)
# network_rules.private_link_access.endpoint_resource_id: "string" â€” required.
# network_rules.private_link_access.endpoint_tenant_id: "string" â€” optional, computed/defaultable.
# queue_properties { ... } â€” nested block (list; min=0; max=1)
# queue_properties.cors_rule { ... } â€” nested block (list; min=0; max=5)
# queue_properties.cors_rule.allowed_headers: ["list","string"] â€” required.
# queue_properties.cors_rule.allowed_methods: ["list","string"] â€” required.
# queue_properties.cors_rule.allowed_origins: ["list","string"] â€” required.
# queue_properties.cors_rule.exposed_headers: ["list","string"] â€” required.
# queue_properties.cors_rule.max_age_in_seconds: "number" â€” required.
# queue_properties.hour_metrics { ... } â€” nested block (list; min=0; max=1)
# queue_properties.hour_metrics.enabled: "bool" â€” required.
# queue_properties.hour_metrics.include_apis: "bool" â€” optional.
# queue_properties.hour_metrics.retention_policy_days: "number" â€” optional.
# queue_properties.hour_metrics.version: "string" â€” required.
# queue_properties.logging { ... } â€” nested block (list; min=0; max=1)
# queue_properties.logging.delete: "bool" â€” required.
# queue_properties.logging.read: "bool" â€” required.
# queue_properties.logging.retention_policy_days: "number" â€” optional.
# queue_properties.logging.version: "string" â€” required.
# queue_properties.logging.write: "bool" â€” required.
# queue_properties.minute_metrics { ... } â€” nested block (list; min=0; max=1)
# queue_properties.minute_metrics.enabled: "bool" â€” required.
# queue_properties.minute_metrics.include_apis: "bool" â€” optional.
# queue_properties.minute_metrics.retention_policy_days: "number" â€” optional.
# queue_properties.minute_metrics.version: "string" â€” required.
# routing { ... } â€” nested block (list; min=0; max=1)
# routing.choice: "string" â€” optional.
# routing.publish_internet_endpoints: "bool" â€” optional.
# routing.publish_microsoft_endpoints: "bool" â€” optional.
# sas_policy { ... } â€” nested block (list; min=0; max=1)
# sas_policy.expiration_action: "string" â€” optional.
# sas_policy.expiration_period: "string" â€” required.
# share_properties { ... } â€” nested block (list; min=0; max=1)
# share_properties.cors_rule { ... } â€” nested block (list; min=0; max=5)
# share_properties.cors_rule.allowed_headers: ["list","string"] â€” required.
# share_properties.cors_rule.allowed_methods: ["list","string"] â€” required.
# share_properties.cors_rule.allowed_origins: ["list","string"] â€” required.
# share_properties.cors_rule.exposed_headers: ["list","string"] â€” required.
# share_properties.cors_rule.max_age_in_seconds: "number" â€” required.
# share_properties.retention_policy { ... } â€” nested block (list; min=0; max=1)
# share_properties.retention_policy.days: "number" â€” optional.
# share_properties.smb { ... } â€” nested block (list; min=0; max=1)
# share_properties.smb.authentication_types: ["set","string"] â€” optional.
# share_properties.smb.channel_encryption_type: ["set","string"] â€” optional.
# share_properties.smb.kerberos_ticket_encryption_type: ["set","string"] â€” optional.
# share_properties.smb.multichannel_enabled: "bool" â€” optional.
# share_properties.smb.versions: ["set","string"] â€” optional.
# static_website { ... } â€” nested block (list; min=0; max=1)
# static_website.error_404_document: "string" â€” optional.
# static_website.index_document: "string" â€” optional.
# timeouts { ... } â€” nested block (single; min=0; max=unspecified)
# timeouts.create: "string" â€” optional.
# timeouts.delete: "string" â€” optional.
# timeouts.read: "string" â€” optional.
# timeouts.update: "string" â€” optional.
