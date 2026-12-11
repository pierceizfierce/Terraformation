# azurerm_storage_account: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `access_tier` | `"string"` | optional, computed/defaultable | See provider docs |
| `account_kind` | `"string"` | optional | See provider docs |
| `account_replication_type` | `"string"` | required | See provider docs |
| `account_tier` | `"string"` | required | See provider docs |
| `allow_nested_items_to_be_public` | `"bool"` | optional | See provider docs |
| `allowed_copy_scope` | `"string"` | optional | See provider docs |
| `cross_tenant_replication_enabled` | `"bool"` | optional | See provider docs |
| `default_to_oauth_authentication` | `"bool"` | optional | See provider docs |
| `dns_endpoint_type` | `"string"` | optional | See provider docs |
| `edge_zone` | `"string"` | optional | See provider docs |
| `https_traffic_only_enabled` | `"bool"` | optional | See provider docs |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `infrastructure_encryption_enabled` | `"bool"` | optional | See provider docs |
| `is_hns_enabled` | `"bool"` | optional | See provider docs |
| `large_file_share_enabled` | `"bool"` | optional, computed/defaultable | See provider docs |
| `local_user_enabled` | `"bool"` | optional | See provider docs |
| `location` | `"string"` | required | See provider docs |
| `min_tls_version` | `"string"` | optional | See provider docs |
| `name` | `"string"` | required | See provider docs |
| `nfsv3_enabled` | `"bool"` | optional | See provider docs |
| `primary_access_key` | `"string"` | computed-only, sensitive | See provider docs |
| `primary_blob_connection_string` | `"string"` | computed-only, sensitive | See provider docs |
| `primary_blob_endpoint` | `"string"` | computed-only | See provider docs |
| `primary_blob_host` | `"string"` | computed-only | See provider docs |
| `primary_blob_internet_endpoint` | `"string"` | computed-only | See provider docs |
| `primary_blob_internet_host` | `"string"` | computed-only | See provider docs |
| `primary_blob_microsoft_endpoint` | `"string"` | computed-only | See provider docs |
| `primary_blob_microsoft_host` | `"string"` | computed-only | See provider docs |
| `primary_connection_string` | `"string"` | computed-only, sensitive | See provider docs |
| `primary_dfs_endpoint` | `"string"` | computed-only | See provider docs |
| `primary_dfs_host` | `"string"` | computed-only | See provider docs |
| `primary_dfs_internet_endpoint` | `"string"` | computed-only | See provider docs |
| `primary_dfs_internet_host` | `"string"` | computed-only | See provider docs |
| `primary_dfs_microsoft_endpoint` | `"string"` | computed-only | See provider docs |
| `primary_dfs_microsoft_host` | `"string"` | computed-only | See provider docs |
| `primary_file_endpoint` | `"string"` | computed-only | See provider docs |
| `primary_file_host` | `"string"` | computed-only | See provider docs |
| `primary_file_internet_endpoint` | `"string"` | computed-only | See provider docs |
| `primary_file_internet_host` | `"string"` | computed-only | See provider docs |
| `primary_file_microsoft_endpoint` | `"string"` | computed-only | See provider docs |
| `primary_file_microsoft_host` | `"string"` | computed-only | See provider docs |
| `primary_location` | `"string"` | computed-only | See provider docs |
| `primary_queue_endpoint` | `"string"` | computed-only | See provider docs |
| `primary_queue_host` | `"string"` | computed-only | See provider docs |
| `primary_queue_microsoft_endpoint` | `"string"` | computed-only | See provider docs |
| `primary_queue_microsoft_host` | `"string"` | computed-only | See provider docs |
| `primary_table_endpoint` | `"string"` | computed-only | See provider docs |
| `primary_table_host` | `"string"` | computed-only | See provider docs |
| `primary_table_microsoft_endpoint` | `"string"` | computed-only | See provider docs |
| `primary_table_microsoft_host` | `"string"` | computed-only | See provider docs |
| `primary_web_endpoint` | `"string"` | computed-only | See provider docs |
| `primary_web_host` | `"string"` | computed-only | See provider docs |
| `primary_web_internet_endpoint` | `"string"` | computed-only | See provider docs |
| `primary_web_internet_host` | `"string"` | computed-only | See provider docs |
| `primary_web_microsoft_endpoint` | `"string"` | computed-only | See provider docs |
| `primary_web_microsoft_host` | `"string"` | computed-only | See provider docs |
| `provisioned_billing_model_version` | `"string"` | optional | See provider docs |
| `public_network_access_enabled` | `"bool"` | optional | See provider docs |
| `queue_encryption_key_type` | `"string"` | optional | See provider docs |
| `resource_group_name` | `"string"` | required | See provider docs |
| `secondary_access_key` | `"string"` | computed-only, sensitive | See provider docs |
| `secondary_blob_connection_string` | `"string"` | computed-only, sensitive | See provider docs |
| `secondary_blob_endpoint` | `"string"` | computed-only | See provider docs |
| `secondary_blob_host` | `"string"` | computed-only | See provider docs |
| `secondary_blob_internet_endpoint` | `"string"` | computed-only | See provider docs |
| `secondary_blob_internet_host` | `"string"` | computed-only | See provider docs |
| `secondary_blob_microsoft_endpoint` | `"string"` | computed-only | See provider docs |
| `secondary_blob_microsoft_host` | `"string"` | computed-only | See provider docs |
| `secondary_connection_string` | `"string"` | computed-only, sensitive | See provider docs |
| `secondary_dfs_endpoint` | `"string"` | computed-only | See provider docs |
| `secondary_dfs_host` | `"string"` | computed-only | See provider docs |
| `secondary_dfs_internet_endpoint` | `"string"` | computed-only | See provider docs |
| `secondary_dfs_internet_host` | `"string"` | computed-only | See provider docs |
| `secondary_dfs_microsoft_endpoint` | `"string"` | computed-only | See provider docs |
| `secondary_dfs_microsoft_host` | `"string"` | computed-only | See provider docs |
| `secondary_file_endpoint` | `"string"` | computed-only | See provider docs |
| `secondary_file_host` | `"string"` | computed-only | See provider docs |
| `secondary_file_internet_endpoint` | `"string"` | computed-only | See provider docs |
| `secondary_file_internet_host` | `"string"` | computed-only | See provider docs |
| `secondary_file_microsoft_endpoint` | `"string"` | computed-only | See provider docs |
| `secondary_file_microsoft_host` | `"string"` | computed-only | See provider docs |
| `secondary_location` | `"string"` | computed-only | See provider docs |
| `secondary_queue_endpoint` | `"string"` | computed-only | See provider docs |
| `secondary_queue_host` | `"string"` | computed-only | See provider docs |
| `secondary_queue_microsoft_endpoint` | `"string"` | computed-only | See provider docs |
| `secondary_queue_microsoft_host` | `"string"` | computed-only | See provider docs |
| `secondary_table_endpoint` | `"string"` | computed-only | See provider docs |
| `secondary_table_host` | `"string"` | computed-only | See provider docs |
| `secondary_table_microsoft_endpoint` | `"string"` | computed-only | See provider docs |
| `secondary_table_microsoft_host` | `"string"` | computed-only | See provider docs |
| `secondary_web_endpoint` | `"string"` | computed-only | See provider docs |
| `secondary_web_host` | `"string"` | computed-only | See provider docs |
| `secondary_web_internet_endpoint` | `"string"` | computed-only | See provider docs |
| `secondary_web_internet_host` | `"string"` | computed-only | See provider docs |
| `secondary_web_microsoft_endpoint` | `"string"` | computed-only | See provider docs |
| `secondary_web_microsoft_host` | `"string"` | computed-only | See provider docs |
| `sftp_enabled` | `"bool"` | optional | See provider docs |
| `shared_access_key_enabled` | `"bool"` | optional | See provider docs |
| `table_encryption_key_type` | `"string"` | optional | See provider docs |
| `tags` | `["map","string"]` | optional | See provider docs |
| `azure_files_authentication` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `azure_files_authentication.default_share_level_permission` | `"string"` | optional | See provider docs |
| `azure_files_authentication.directory_type` | `"string"` | required | See provider docs |
| `azure_files_authentication.active_directory` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `azure_files_authentication.active_directory.domain_guid` | `"string"` | required | See provider docs |
| `azure_files_authentication.active_directory.domain_name` | `"string"` | required | See provider docs |
| `azure_files_authentication.active_directory.domain_sid` | `"string"` | optional | See provider docs |
| `azure_files_authentication.active_directory.forest_name` | `"string"` | optional | See provider docs |
| `azure_files_authentication.active_directory.netbios_domain_name` | `"string"` | optional | See provider docs |
| `azure_files_authentication.active_directory.storage_sid` | `"string"` | optional | See provider docs |
| `blob_properties` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `blob_properties.change_feed_enabled` | `"bool"` | optional | See provider docs |
| `blob_properties.change_feed_retention_in_days` | `"number"` | optional | See provider docs |
| `blob_properties.default_service_version` | `"string"` | optional, computed/defaultable | See provider docs |
| `blob_properties.last_access_time_enabled` | `"bool"` | optional | See provider docs |
| `blob_properties.versioning_enabled` | `"bool"` | optional | See provider docs |
| `blob_properties.container_delete_retention_policy` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `blob_properties.container_delete_retention_policy.days` | `"number"` | optional | See provider docs |
| `blob_properties.cors_rule` | nested block | list; min=0; max=5 | Consult provider docs for interactions |
| `blob_properties.cors_rule.allowed_headers` | `["list","string"]` | required | See provider docs |
| `blob_properties.cors_rule.allowed_methods` | `["list","string"]` | required | See provider docs |
| `blob_properties.cors_rule.allowed_origins` | `["list","string"]` | required | See provider docs |
| `blob_properties.cors_rule.exposed_headers` | `["list","string"]` | required | See provider docs |
| `blob_properties.cors_rule.max_age_in_seconds` | `"number"` | required | See provider docs |
| `blob_properties.delete_retention_policy` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `blob_properties.delete_retention_policy.days` | `"number"` | optional | See provider docs |
| `blob_properties.delete_retention_policy.permanent_delete_enabled` | `"bool"` | optional | See provider docs |
| `blob_properties.restore_policy` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `blob_properties.restore_policy.days` | `"number"` | required | See provider docs |
| `custom_domain` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `custom_domain.name` | `"string"` | required | See provider docs |
| `custom_domain.use_subdomain` | `"bool"` | optional | See provider docs |
| `customer_managed_key` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `customer_managed_key.key_vault_key_id` | `"string"` | optional, computed/defaultable | See provider docs |
| `customer_managed_key.managed_hsm_key_id` | `"string"` | optional, computed/defaultable, deprecated | See provider docs |
| `customer_managed_key.user_assigned_identity_id` | `"string"` | required | See provider docs |
| `identity` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `identity.identity_ids` | `["set","string"]` | optional | See provider docs |
| `identity.principal_id` | `"string"` | computed-only | See provider docs |
| `identity.tenant_id` | `"string"` | computed-only | See provider docs |
| `identity.type` | `"string"` | required | See provider docs |
| `immutability_policy` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `immutability_policy.allow_protected_append_writes` | `"bool"` | required | See provider docs |
| `immutability_policy.period_since_creation_in_days` | `"number"` | required | See provider docs |
| `immutability_policy.state` | `"string"` | required | See provider docs |
| `network_rules` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `network_rules.bypass` | `["set","string"]` | optional, computed/defaultable | See provider docs |
| `network_rules.default_action` | `"string"` | required | See provider docs |
| `network_rules.ip_rules` | `["set","string"]` | optional, computed/defaultable | See provider docs |
| `network_rules.virtual_network_subnet_ids` | `["set","string"]` | optional, computed/defaultable | See provider docs |
| `network_rules.private_link_access` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `network_rules.private_link_access.endpoint_resource_id` | `"string"` | required | See provider docs |
| `network_rules.private_link_access.endpoint_tenant_id` | `"string"` | optional, computed/defaultable | See provider docs |
| `queue_properties` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `queue_properties.cors_rule` | nested block | list; min=0; max=5 | Consult provider docs for interactions |
| `queue_properties.cors_rule.allowed_headers` | `["list","string"]` | required | See provider docs |
| `queue_properties.cors_rule.allowed_methods` | `["list","string"]` | required | See provider docs |
| `queue_properties.cors_rule.allowed_origins` | `["list","string"]` | required | See provider docs |
| `queue_properties.cors_rule.exposed_headers` | `["list","string"]` | required | See provider docs |
| `queue_properties.cors_rule.max_age_in_seconds` | `"number"` | required | See provider docs |
| `queue_properties.hour_metrics` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `queue_properties.hour_metrics.enabled` | `"bool"` | required | See provider docs |
| `queue_properties.hour_metrics.include_apis` | `"bool"` | optional | See provider docs |
| `queue_properties.hour_metrics.retention_policy_days` | `"number"` | optional | See provider docs |
| `queue_properties.hour_metrics.version` | `"string"` | required | See provider docs |
| `queue_properties.logging` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `queue_properties.logging.delete` | `"bool"` | required | See provider docs |
| `queue_properties.logging.read` | `"bool"` | required | See provider docs |
| `queue_properties.logging.retention_policy_days` | `"number"` | optional | See provider docs |
| `queue_properties.logging.version` | `"string"` | required | See provider docs |
| `queue_properties.logging.write` | `"bool"` | required | See provider docs |
| `queue_properties.minute_metrics` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `queue_properties.minute_metrics.enabled` | `"bool"` | required | See provider docs |
| `queue_properties.minute_metrics.include_apis` | `"bool"` | optional | See provider docs |
| `queue_properties.minute_metrics.retention_policy_days` | `"number"` | optional | See provider docs |
| `queue_properties.minute_metrics.version` | `"string"` | required | See provider docs |
| `routing` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `routing.choice` | `"string"` | optional | See provider docs |
| `routing.publish_internet_endpoints` | `"bool"` | optional | See provider docs |
| `routing.publish_microsoft_endpoints` | `"bool"` | optional | See provider docs |
| `sas_policy` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `sas_policy.expiration_action` | `"string"` | optional | See provider docs |
| `sas_policy.expiration_period` | `"string"` | required | See provider docs |
| `share_properties` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `share_properties.cors_rule` | nested block | list; min=0; max=5 | Consult provider docs for interactions |
| `share_properties.cors_rule.allowed_headers` | `["list","string"]` | required | See provider docs |
| `share_properties.cors_rule.allowed_methods` | `["list","string"]` | required | See provider docs |
| `share_properties.cors_rule.allowed_origins` | `["list","string"]` | required | See provider docs |
| `share_properties.cors_rule.exposed_headers` | `["list","string"]` | required | See provider docs |
| `share_properties.cors_rule.max_age_in_seconds` | `"number"` | required | See provider docs |
| `share_properties.retention_policy` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `share_properties.retention_policy.days` | `"number"` | optional | See provider docs |
| `share_properties.smb` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `share_properties.smb.authentication_types` | `["set","string"]` | optional | See provider docs |
| `share_properties.smb.channel_encryption_type` | `["set","string"]` | optional | See provider docs |
| `share_properties.smb.kerberos_ticket_encryption_type` | `["set","string"]` | optional | See provider docs |
| `share_properties.smb.multichannel_enabled` | `"bool"` | optional | See provider docs |
| `share_properties.smb.versions` | `["set","string"]` | optional | See provider docs |
| `static_website` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `static_website.error_404_document` | `"string"` | optional | See provider docs |
| `static_website.index_document` | `"string"` | optional | See provider docs |
| `timeouts` | nested block | single; min=0; max=unspecified | Consult provider docs for interactions |
| `timeouts.create` | `"string"` | optional | See provider docs |
| `timeouts.delete` | `"string"` | optional | See provider docs |
| `timeouts.read` | `"string"` | optional | See provider docs |
| `timeouts.update` | `"string"` | optional | See provider docs |
