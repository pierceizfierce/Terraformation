# azurerm_kubernetes_cluster: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `ai_toolchain_operator_enabled` | `"bool"` | optional | See provider docs |
| `automatic_upgrade_channel` | `"string"` | optional | See provider docs |
| `azure_policy_enabled` | `"bool"` | optional | See provider docs |
| `cost_analysis_enabled` | `"bool"` | optional | See provider docs |
| `current_kubernetes_version` | `"string"` | computed-only | See provider docs |
| `custom_ca_trust_certificates_base64` | `["list","string"]` | optional | See provider docs |
| `disk_encryption_set_id` | `"string"` | optional | See provider docs |
| `dns_prefix` | `"string"` | optional | See provider docs |
| `dns_prefix_private_cluster` | `"string"` | optional | See provider docs |
| `edge_zone` | `"string"` | optional | See provider docs |
| `fqdn` | `"string"` | computed-only | See provider docs |
| `http_application_routing_enabled` | `"bool"` | optional | See provider docs |
| `http_application_routing_zone_name` | `"string"` | computed-only | See provider docs |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `image_cleaner_enabled` | `"bool"` | optional | See provider docs |
| `image_cleaner_interval_hours` | `"number"` | optional | See provider docs |
| `kube_admin_config` | `["list",["object",{"client_certificate":"string","client_key":"string","cluster_ca_certificate":"string","host":"string","password":"string","username":"string"}]]` | computed-only, sensitive | See provider docs |
| `kube_admin_config_raw` | `"string"` | computed-only, sensitive | See provider docs |
| `kube_config` | `["list",["object",{"client_certificate":"string","client_key":"string","cluster_ca_certificate":"string","host":"string","password":"string","username":"string"}]]` | computed-only, sensitive | See provider docs |
| `kube_config_raw` | `"string"` | computed-only, sensitive | See provider docs |
| `kubernetes_version` | `"string"` | optional, computed/defaultable | See provider docs |
| `local_account_disabled` | `"bool"` | optional | See provider docs |
| `location` | `"string"` | required | See provider docs |
| `name` | `"string"` | required | See provider docs |
| `node_os_upgrade_channel` | `"string"` | optional | See provider docs |
| `node_resource_group` | `"string"` | optional, computed/defaultable | See provider docs |
| `node_resource_group_id` | `"string"` | computed-only | See provider docs |
| `oidc_issuer_enabled` | `"bool"` | optional | See provider docs |
| `oidc_issuer_url` | `"string"` | computed-only | See provider docs |
| `open_service_mesh_enabled` | `"bool"` | optional | See provider docs |
| `portal_fqdn` | `"string"` | computed-only | See provider docs |
| `private_cluster_enabled` | `"bool"` | optional | See provider docs |
| `private_cluster_public_fqdn_enabled` | `"bool"` | optional | See provider docs |
| `private_dns_zone_id` | `"string"` | optional, computed/defaultable | See provider docs |
| `private_fqdn` | `"string"` | computed-only | See provider docs |
| `resource_group_name` | `"string"` | required | See provider docs |
| `role_based_access_control_enabled` | `"bool"` | optional | See provider docs |
| `run_command_enabled` | `"bool"` | optional | See provider docs |
| `sku_tier` | `"string"` | optional | See provider docs |
| `support_plan` | `"string"` | optional | See provider docs |
| `tags` | `["map","string"]` | optional | See provider docs |
| `workload_identity_enabled` | `"bool"` | optional | See provider docs |
| `aci_connector_linux` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `aci_connector_linux.connector_identity` | `["list",["object",{"client_id":"string","object_id":"string","user_assigned_identity_id":"string"}]]` | computed-only | See provider docs |
| `aci_connector_linux.subnet_name` | `"string"` | required | See provider docs |
| `api_server_access_profile` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `api_server_access_profile.authorized_ip_ranges` | `["set","string"]` | optional | See provider docs |
| `api_server_access_profile.subnet_id` | `"string"` | optional | See provider docs |
| `api_server_access_profile.virtual_network_integration_enabled` | `"bool"` | optional | See provider docs |
| `auto_scaler_profile` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `auto_scaler_profile.balance_similar_node_groups` | `"bool"` | optional | See provider docs |
| `auto_scaler_profile.daemonset_eviction_for_empty_nodes_enabled` | `"bool"` | optional | See provider docs |
| `auto_scaler_profile.daemonset_eviction_for_occupied_nodes_enabled` | `"bool"` | optional | See provider docs |
| `auto_scaler_profile.empty_bulk_delete_max` | `"string"` | optional, computed/defaultable | See provider docs |
| `auto_scaler_profile.expander` | `"string"` | optional | See provider docs |
| `auto_scaler_profile.ignore_daemonsets_utilization_enabled` | `"bool"` | optional | See provider docs |
| `auto_scaler_profile.max_graceful_termination_sec` | `"string"` | optional, computed/defaultable | See provider docs |
| `auto_scaler_profile.max_node_provisioning_time` | `"string"` | optional | See provider docs |
| `auto_scaler_profile.max_unready_nodes` | `"number"` | optional | See provider docs |
| `auto_scaler_profile.max_unready_percentage` | `"number"` | optional | See provider docs |
| `auto_scaler_profile.new_pod_scale_up_delay` | `"string"` | optional, computed/defaultable | See provider docs |
| `auto_scaler_profile.scale_down_delay_after_add` | `"string"` | optional, computed/defaultable | See provider docs |
| `auto_scaler_profile.scale_down_delay_after_delete` | `"string"` | optional, computed/defaultable | See provider docs |
| `auto_scaler_profile.scale_down_delay_after_failure` | `"string"` | optional, computed/defaultable | See provider docs |
| `auto_scaler_profile.scale_down_unneeded` | `"string"` | optional, computed/defaultable | See provider docs |
| `auto_scaler_profile.scale_down_unready` | `"string"` | optional, computed/defaultable | See provider docs |
| `auto_scaler_profile.scale_down_utilization_threshold` | `"string"` | optional, computed/defaultable | See provider docs |
| `auto_scaler_profile.scan_interval` | `"string"` | optional, computed/defaultable | See provider docs |
| `auto_scaler_profile.skip_nodes_with_local_storage` | `"bool"` | optional | See provider docs |
| `auto_scaler_profile.skip_nodes_with_system_pods` | `"bool"` | optional | See provider docs |
| `azure_active_directory_role_based_access_control` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `azure_active_directory_role_based_access_control.admin_group_object_ids` | `["list","string"]` | optional | See provider docs |
| `azure_active_directory_role_based_access_control.azure_rbac_enabled` | `"bool"` | optional | See provider docs |
| `azure_active_directory_role_based_access_control.tenant_id` | `"string"` | optional, computed/defaultable | See provider docs |
| `bootstrap_profile` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `bootstrap_profile.artifact_source` | `"string"` | optional | See provider docs |
| `bootstrap_profile.container_registry_id` | `"string"` | optional | See provider docs |
| `confidential_computing` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `confidential_computing.sgx_quote_helper_enabled` | `"bool"` | required | See provider docs |
| `default_node_pool` | nested block | list; min=1; max=1 | Consult provider docs for interactions |
| `default_node_pool.auto_scaling_enabled` | `"bool"` | optional | See provider docs |
| `default_node_pool.capacity_reservation_group_id` | `"string"` | optional | See provider docs |
| `default_node_pool.fips_enabled` | `"bool"` | optional | See provider docs |
| `default_node_pool.gpu_driver` | `"string"` | optional | See provider docs |
| `default_node_pool.gpu_instance` | `"string"` | optional | See provider docs |
| `default_node_pool.host_encryption_enabled` | `"bool"` | optional | See provider docs |
| `default_node_pool.host_group_id` | `"string"` | optional | See provider docs |
| `default_node_pool.kubelet_disk_type` | `"string"` | optional, computed/defaultable | See provider docs |
| `default_node_pool.max_count` | `"number"` | optional | See provider docs |
| `default_node_pool.max_pods` | `"number"` | optional, computed/defaultable | See provider docs |
| `default_node_pool.min_count` | `"number"` | optional | See provider docs |
| `default_node_pool.name` | `"string"` | required | See provider docs |
| `default_node_pool.node_count` | `"number"` | optional, computed/defaultable | See provider docs |
| `default_node_pool.node_labels` | `["map","string"]` | optional, computed/defaultable | See provider docs |
| `default_node_pool.node_public_ip_enabled` | `"bool"` | optional | See provider docs |
| `default_node_pool.node_public_ip_prefix_id` | `"string"` | optional | See provider docs |
| `default_node_pool.only_critical_addons_enabled` | `"bool"` | optional | See provider docs |
| `default_node_pool.orchestrator_version` | `"string"` | optional, computed/defaultable | See provider docs |
| `default_node_pool.os_disk_size_gb` | `"number"` | optional, computed/defaultable | See provider docs |
| `default_node_pool.os_disk_type` | `"string"` | optional | See provider docs |
| `default_node_pool.os_sku` | `"string"` | optional, computed/defaultable | See provider docs |
| `default_node_pool.pod_subnet_id` | `"string"` | optional | See provider docs |
| `default_node_pool.proximity_placement_group_id` | `"string"` | optional | See provider docs |
| `default_node_pool.scale_down_mode` | `"string"` | optional | See provider docs |
| `default_node_pool.snapshot_id` | `"string"` | optional | See provider docs |
| `default_node_pool.tags` | `["map","string"]` | optional | See provider docs |
| `default_node_pool.temporary_name_for_rotation` | `"string"` | optional | See provider docs |
| `default_node_pool.type` | `"string"` | optional | See provider docs |
| `default_node_pool.ultra_ssd_enabled` | `"bool"` | optional | See provider docs |
| `default_node_pool.vm_size` | `"string"` | optional, computed/defaultable | See provider docs |
| `default_node_pool.vnet_subnet_id` | `"string"` | optional | See provider docs |
| `default_node_pool.workload_runtime` | `"string"` | optional, computed/defaultable | See provider docs |
| `default_node_pool.zones` | `["set","string"]` | optional | See provider docs |
| `default_node_pool.kubelet_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `default_node_pool.kubelet_config.allowed_unsafe_sysctls` | `["set","string"]` | optional | See provider docs |
| `default_node_pool.kubelet_config.container_log_max_line` | `"number"` | optional | See provider docs |
| `default_node_pool.kubelet_config.container_log_max_size_mb` | `"number"` | optional | See provider docs |
| `default_node_pool.kubelet_config.cpu_cfs_quota_enabled` | `"bool"` | optional | See provider docs |
| `default_node_pool.kubelet_config.cpu_cfs_quota_period` | `"string"` | optional | See provider docs |
| `default_node_pool.kubelet_config.cpu_manager_policy` | `"string"` | optional | See provider docs |
| `default_node_pool.kubelet_config.image_gc_high_threshold` | `"number"` | optional | See provider docs |
| `default_node_pool.kubelet_config.image_gc_low_threshold` | `"number"` | optional | See provider docs |
| `default_node_pool.kubelet_config.pod_max_pid` | `"number"` | optional | See provider docs |
| `default_node_pool.kubelet_config.topology_manager_policy` | `"string"` | optional | See provider docs |
| `default_node_pool.linux_os_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `default_node_pool.linux_os_config.swap_file_size_mb` | `"number"` | optional | See provider docs |
| `default_node_pool.linux_os_config.transparent_huge_page` | `"string"` | optional, computed/defaultable | See provider docs |
| `default_node_pool.linux_os_config.transparent_huge_page_defrag` | `"string"` | optional | See provider docs |
| `default_node_pool.linux_os_config.transparent_huge_page_enabled` | `"string"` | optional, computed/defaultable, deprecated | See provider docs |
| `default_node_pool.linux_os_config.sysctl_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `default_node_pool.linux_os_config.sysctl_config.fs_aio_max_nr` | `"number"` | optional | See provider docs |
| `default_node_pool.linux_os_config.sysctl_config.fs_file_max` | `"number"` | optional | See provider docs |
| `default_node_pool.linux_os_config.sysctl_config.fs_inotify_max_user_watches` | `"number"` | optional | See provider docs |
| `default_node_pool.linux_os_config.sysctl_config.fs_nr_open` | `"number"` | optional | See provider docs |
| `default_node_pool.linux_os_config.sysctl_config.kernel_threads_max` | `"number"` | optional | See provider docs |
| `default_node_pool.linux_os_config.sysctl_config.net_core_netdev_max_backlog` | `"number"` | optional | See provider docs |
| `default_node_pool.linux_os_config.sysctl_config.net_core_optmem_max` | `"number"` | optional | See provider docs |
| `default_node_pool.linux_os_config.sysctl_config.net_core_rmem_default` | `"number"` | optional | See provider docs |
| `default_node_pool.linux_os_config.sysctl_config.net_core_rmem_max` | `"number"` | optional | See provider docs |
| `default_node_pool.linux_os_config.sysctl_config.net_core_somaxconn` | `"number"` | optional | See provider docs |
| `default_node_pool.linux_os_config.sysctl_config.net_core_wmem_default` | `"number"` | optional | See provider docs |
| `default_node_pool.linux_os_config.sysctl_config.net_core_wmem_max` | `"number"` | optional | See provider docs |
| `default_node_pool.linux_os_config.sysctl_config.net_ipv4_ip_local_port_range_max` | `"number"` | optional | See provider docs |
| `default_node_pool.linux_os_config.sysctl_config.net_ipv4_ip_local_port_range_min` | `"number"` | optional | See provider docs |
| `default_node_pool.linux_os_config.sysctl_config.net_ipv4_neigh_default_gc_thresh1` | `"number"` | optional | See provider docs |
| `default_node_pool.linux_os_config.sysctl_config.net_ipv4_neigh_default_gc_thresh2` | `"number"` | optional | See provider docs |
| `default_node_pool.linux_os_config.sysctl_config.net_ipv4_neigh_default_gc_thresh3` | `"number"` | optional | See provider docs |
| `default_node_pool.linux_os_config.sysctl_config.net_ipv4_tcp_fin_timeout` | `"number"` | optional | See provider docs |
| `default_node_pool.linux_os_config.sysctl_config.net_ipv4_tcp_keepalive_intvl` | `"number"` | optional | See provider docs |
| `default_node_pool.linux_os_config.sysctl_config.net_ipv4_tcp_keepalive_probes` | `"number"` | optional | See provider docs |
| `default_node_pool.linux_os_config.sysctl_config.net_ipv4_tcp_keepalive_time` | `"number"` | optional | See provider docs |
| `default_node_pool.linux_os_config.sysctl_config.net_ipv4_tcp_max_syn_backlog` | `"number"` | optional | See provider docs |
| `default_node_pool.linux_os_config.sysctl_config.net_ipv4_tcp_max_tw_buckets` | `"number"` | optional | See provider docs |
| `default_node_pool.linux_os_config.sysctl_config.net_ipv4_tcp_tw_reuse` | `"bool"` | optional | See provider docs |
| `default_node_pool.linux_os_config.sysctl_config.net_netfilter_nf_conntrack_buckets` | `"number"` | optional | See provider docs |
| `default_node_pool.linux_os_config.sysctl_config.net_netfilter_nf_conntrack_max` | `"number"` | optional | See provider docs |
| `default_node_pool.linux_os_config.sysctl_config.vm_max_map_count` | `"number"` | optional | See provider docs |
| `default_node_pool.linux_os_config.sysctl_config.vm_swappiness` | `"number"` | optional | See provider docs |
| `default_node_pool.linux_os_config.sysctl_config.vm_vfs_cache_pressure` | `"number"` | optional | See provider docs |
| `default_node_pool.node_network_profile` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `default_node_pool.node_network_profile.application_security_group_ids` | `["list","string"]` | optional | See provider docs |
| `default_node_pool.node_network_profile.node_public_ip_tags` | `["map","string"]` | optional | See provider docs |
| `default_node_pool.node_network_profile.allowed_host_ports` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `default_node_pool.node_network_profile.allowed_host_ports.port_end` | `"number"` | optional | See provider docs |
| `default_node_pool.node_network_profile.allowed_host_ports.port_start` | `"number"` | optional | See provider docs |
| `default_node_pool.node_network_profile.allowed_host_ports.protocol` | `"string"` | optional | See provider docs |
| `default_node_pool.upgrade_settings` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `default_node_pool.upgrade_settings.drain_timeout_in_minutes` | `"number"` | optional | See provider docs |
| `default_node_pool.upgrade_settings.max_surge` | `"string"` | required | See provider docs |
| `default_node_pool.upgrade_settings.node_soak_duration_in_minutes` | `"number"` | optional | See provider docs |
| `default_node_pool.upgrade_settings.undrainable_node_behavior` | `"string"` | optional | See provider docs |
| `http_proxy_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `http_proxy_config.http_proxy` | `"string"` | optional | See provider docs |
| `http_proxy_config.https_proxy` | `"string"` | optional | See provider docs |
| `http_proxy_config.no_proxy` | `["set","string"]` | optional | See provider docs |
| `http_proxy_config.trusted_ca` | `"string"` | optional, sensitive | See provider docs |
| `identity` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `identity.identity_ids` | `["set","string"]` | optional | See provider docs |
| `identity.principal_id` | `"string"` | computed-only | See provider docs |
| `identity.tenant_id` | `"string"` | computed-only | See provider docs |
| `identity.type` | `"string"` | required | See provider docs |
| `ingress_application_gateway` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `ingress_application_gateway.effective_gateway_id` | `"string"` | computed-only | See provider docs |
| `ingress_application_gateway.gateway_id` | `"string"` | optional | See provider docs |
| `ingress_application_gateway.gateway_name` | `"string"` | optional | See provider docs |
| `ingress_application_gateway.ingress_application_gateway_identity` | `["list",["object",{"client_id":"string","object_id":"string","user_assigned_identity_id":"string"}]]` | computed-only | See provider docs |
| `ingress_application_gateway.subnet_cidr` | `"string"` | optional | See provider docs |
| `ingress_application_gateway.subnet_id` | `"string"` | optional | See provider docs |
| `key_management_service` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `key_management_service.key_vault_key_id` | `"string"` | required | See provider docs |
| `key_management_service.key_vault_network_access` | `"string"` | optional | See provider docs |
| `key_vault_secrets_provider` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `key_vault_secrets_provider.secret_identity` | `["list",["object",{"client_id":"string","object_id":"string","user_assigned_identity_id":"string"}]]` | computed-only | See provider docs |
| `key_vault_secrets_provider.secret_rotation_enabled` | `"bool"` | optional | See provider docs |
| `key_vault_secrets_provider.secret_rotation_interval` | `"string"` | optional | See provider docs |
| `kubelet_identity` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `kubelet_identity.client_id` | `"string"` | optional, computed/defaultable | See provider docs |
| `kubelet_identity.object_id` | `"string"` | optional, computed/defaultable | See provider docs |
| `kubelet_identity.user_assigned_identity_id` | `"string"` | optional, computed/defaultable | See provider docs |
| `linux_profile` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `linux_profile.admin_username` | `"string"` | required | See provider docs |
| `linux_profile.ssh_key` | nested block | list; min=1; max=1 | Consult provider docs for interactions |
| `linux_profile.ssh_key.key_data` | `"string"` | required | See provider docs |
| `maintenance_window` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `maintenance_window.allowed` | nested block | set; min=0; max=unspecified | Consult provider docs for interactions |
| `maintenance_window.allowed.day` | `"string"` | required | See provider docs |
| `maintenance_window.allowed.hours` | `["set","number"]` | required | See provider docs |
| `maintenance_window.not_allowed` | nested block | set; min=0; max=unspecified | Consult provider docs for interactions |
| `maintenance_window.not_allowed.end` | `"string"` | required | See provider docs |
| `maintenance_window.not_allowed.start` | `"string"` | required | See provider docs |
| `maintenance_window_auto_upgrade` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `maintenance_window_auto_upgrade.day_of_month` | `"number"` | optional | See provider docs |
| `maintenance_window_auto_upgrade.day_of_week` | `"string"` | optional | See provider docs |
| `maintenance_window_auto_upgrade.duration` | `"number"` | required | See provider docs |
| `maintenance_window_auto_upgrade.frequency` | `"string"` | required | See provider docs |
| `maintenance_window_auto_upgrade.interval` | `"number"` | required | See provider docs |
| `maintenance_window_auto_upgrade.start_date` | `"string"` | optional, computed/defaultable | See provider docs |
| `maintenance_window_auto_upgrade.start_time` | `"string"` | optional | See provider docs |
| `maintenance_window_auto_upgrade.utc_offset` | `"string"` | optional | See provider docs |
| `maintenance_window_auto_upgrade.week_index` | `"string"` | optional | See provider docs |
| `maintenance_window_auto_upgrade.not_allowed` | nested block | set; min=0; max=unspecified | Consult provider docs for interactions |
| `maintenance_window_auto_upgrade.not_allowed.end` | `"string"` | required | See provider docs |
| `maintenance_window_auto_upgrade.not_allowed.start` | `"string"` | required | See provider docs |
| `maintenance_window_node_os` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `maintenance_window_node_os.day_of_month` | `"number"` | optional | See provider docs |
| `maintenance_window_node_os.day_of_week` | `"string"` | optional | See provider docs |
| `maintenance_window_node_os.duration` | `"number"` | required | See provider docs |
| `maintenance_window_node_os.frequency` | `"string"` | required | See provider docs |
| `maintenance_window_node_os.interval` | `"number"` | required | See provider docs |
| `maintenance_window_node_os.start_date` | `"string"` | optional, computed/defaultable | See provider docs |
| `maintenance_window_node_os.start_time` | `"string"` | optional | See provider docs |
| `maintenance_window_node_os.utc_offset` | `"string"` | optional | See provider docs |
| `maintenance_window_node_os.week_index` | `"string"` | optional | See provider docs |
| `maintenance_window_node_os.not_allowed` | nested block | set; min=0; max=unspecified | Consult provider docs for interactions |
| `maintenance_window_node_os.not_allowed.end` | `"string"` | required | See provider docs |
| `maintenance_window_node_os.not_allowed.start` | `"string"` | required | See provider docs |
| `microsoft_defender` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `microsoft_defender.log_analytics_workspace_id` | `"string"` | required | See provider docs |
| `monitor_metrics` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `monitor_metrics.annotations_allowed` | `"string"` | optional | See provider docs |
| `monitor_metrics.labels_allowed` | `"string"` | optional | See provider docs |
| `network_profile` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `network_profile.dns_service_ip` | `"string"` | optional, computed/defaultable | See provider docs |
| `network_profile.ip_versions` | `["list","string"]` | optional, computed/defaultable | See provider docs |
| `network_profile.load_balancer_sku` | `"string"` | optional | See provider docs |
| `network_profile.network_data_plane` | `"string"` | optional | See provider docs |
| `network_profile.network_mode` | `"string"` | optional, computed/defaultable | See provider docs |
| `network_profile.network_plugin` | `"string"` | required | See provider docs |
| `network_profile.network_plugin_mode` | `"string"` | optional | See provider docs |
| `network_profile.network_policy` | `"string"` | optional, computed/defaultable | See provider docs |
| `network_profile.outbound_type` | `"string"` | optional | See provider docs |
| `network_profile.pod_cidr` | `"string"` | optional, computed/defaultable | See provider docs |
| `network_profile.pod_cidrs` | `["list","string"]` | optional, computed/defaultable | See provider docs |
| `network_profile.service_cidr` | `"string"` | optional, computed/defaultable | See provider docs |
| `network_profile.service_cidrs` | `["list","string"]` | optional, computed/defaultable | See provider docs |
| `network_profile.advanced_networking` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `network_profile.advanced_networking.observability_enabled` | `"bool"` | optional | See provider docs |
| `network_profile.advanced_networking.security_enabled` | `"bool"` | optional | See provider docs |
| `network_profile.load_balancer_profile` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `network_profile.load_balancer_profile.backend_pool_type` | `"string"` | optional | See provider docs |
| `network_profile.load_balancer_profile.effective_outbound_ips` | `["set","string"]` | computed-only | See provider docs |
| `network_profile.load_balancer_profile.idle_timeout_in_minutes` | `"number"` | optional | See provider docs |
| `network_profile.load_balancer_profile.managed_outbound_ip_count` | `"number"` | optional, computed/defaultable | See provider docs |
| `network_profile.load_balancer_profile.managed_outbound_ipv6_count` | `"number"` | optional, computed/defaultable | See provider docs |
| `network_profile.load_balancer_profile.outbound_ip_address_ids` | `["set","string"]` | optional | See provider docs |
| `network_profile.load_balancer_profile.outbound_ip_prefix_ids` | `["set","string"]` | optional | See provider docs |
| `network_profile.load_balancer_profile.outbound_ports_allocated` | `"number"` | optional | See provider docs |
| `network_profile.nat_gateway_profile` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `network_profile.nat_gateway_profile.effective_outbound_ips` | `["set","string"]` | computed-only | See provider docs |
| `network_profile.nat_gateway_profile.idle_timeout_in_minutes` | `"number"` | optional | See provider docs |
| `network_profile.nat_gateway_profile.managed_outbound_ip_count` | `"number"` | optional, computed/defaultable | See provider docs |
| `node_provisioning_profile` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_provisioning_profile.default_node_pools` | `"string"` | optional | See provider docs |
| `node_provisioning_profile.mode` | `"string"` | optional | See provider docs |
| `oms_agent` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `oms_agent.log_analytics_workspace_id` | `"string"` | required | See provider docs |
| `oms_agent.msi_auth_for_monitoring_enabled` | `"bool"` | optional | See provider docs |
| `oms_agent.oms_agent_identity` | `["list",["object",{"client_id":"string","object_id":"string","user_assigned_identity_id":"string"}]]` | computed-only | See provider docs |
| `service_mesh_profile` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `service_mesh_profile.external_ingress_gateway_enabled` | `"bool"` | optional | See provider docs |
| `service_mesh_profile.internal_ingress_gateway_enabled` | `"bool"` | optional | See provider docs |
| `service_mesh_profile.mode` | `"string"` | required | See provider docs |
| `service_mesh_profile.revisions` | `["list","string"]` | required | See provider docs |
| `service_mesh_profile.certificate_authority` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `service_mesh_profile.certificate_authority.cert_chain_object_name` | `"string"` | required | See provider docs |
| `service_mesh_profile.certificate_authority.cert_object_name` | `"string"` | required | See provider docs |
| `service_mesh_profile.certificate_authority.key_object_name` | `"string"` | required | See provider docs |
| `service_mesh_profile.certificate_authority.key_vault_id` | `"string"` | required | See provider docs |
| `service_mesh_profile.certificate_authority.root_cert_object_name` | `"string"` | required | See provider docs |
| `service_principal` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `service_principal.client_id` | `"string"` | required | See provider docs |
| `service_principal.client_secret` | `"string"` | required, sensitive | See provider docs |
| `storage_profile` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `storage_profile.blob_driver_enabled` | `"bool"` | optional | See provider docs |
| `storage_profile.disk_driver_enabled` | `"bool"` | optional | See provider docs |
| `storage_profile.file_driver_enabled` | `"bool"` | optional | See provider docs |
| `storage_profile.snapshot_controller_enabled` | `"bool"` | optional | See provider docs |
| `timeouts` | nested block | single; min=0; max=unspecified | Consult provider docs for interactions |
| `timeouts.create` | `"string"` | optional | See provider docs |
| `timeouts.delete` | `"string"` | optional | See provider docs |
| `timeouts.read` | `"string"` | optional | See provider docs |
| `timeouts.update` | `"string"` | optional | See provider docs |
| `upgrade_override` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `upgrade_override.effective_until` | `"string"` | optional | See provider docs |
| `upgrade_override.force_upgrade_enabled` | `"bool"` | required | See provider docs |
| `web_app_routing` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `web_app_routing.default_nginx_controller` | `"string"` | optional | See provider docs |
| `web_app_routing.dns_zone_ids` | `["list","string"]` | required | See provider docs |
| `web_app_routing.web_app_routing_identity` | `["list",["object",{"client_id":"string","object_id":"string","user_assigned_identity_id":"string"}]]` | computed-only | See provider docs |
| `windows_profile` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `windows_profile.admin_password` | `"string"` | required, sensitive | See provider docs |
| `windows_profile.admin_username` | `"string"` | required | See provider docs |
| `windows_profile.license` | `"string"` | optional | See provider docs |
| `windows_profile.gmsa` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `windows_profile.gmsa.dns_server` | `"string"` | required | See provider docs |
| `windows_profile.gmsa.root_domain` | `"string"` | required | See provider docs |
| `workload_autoscaler_profile` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `workload_autoscaler_profile.keda_enabled` | `"bool"` | optional | See provider docs |
| `workload_autoscaler_profile.vertical_pod_autoscaler_enabled` | `"bool"` | optional | See provider docs |
