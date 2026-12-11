# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# ai_toolchain_operator_enabled: "bool" â€” optional.
# automatic_upgrade_channel: "string" â€” optional.
# azure_policy_enabled: "bool" â€” optional.
# cost_analysis_enabled: "bool" â€” optional.
# current_kubernetes_version: "string" â€” computed-only.
# custom_ca_trust_certificates_base64: ["list","string"] â€” optional.
# disk_encryption_set_id: "string" â€” optional.
# dns_prefix: "string" â€” optional.
# dns_prefix_private_cluster: "string" â€” optional.
# edge_zone: "string" â€” optional.
# fqdn: "string" â€” computed-only.
# http_application_routing_enabled: "bool" â€” optional.
# http_application_routing_zone_name: "string" â€” computed-only.
# id: "string" â€” optional, computed/defaultable.
# image_cleaner_enabled: "bool" â€” optional.
# image_cleaner_interval_hours: "number" â€” optional.
# kube_admin_config: ["list",["object",{"client_certificate":"string","client_key":"string","cluster_ca_certificate":"string","host":"string","password":"string","username":"string"}]] â€” computed-only, sensitive.
# kube_admin_config_raw: "string" â€” computed-only, sensitive.
# kube_config: ["list",["object",{"client_certificate":"string","client_key":"string","cluster_ca_certificate":"string","host":"string","password":"string","username":"string"}]] â€” computed-only, sensitive.
# kube_config_raw: "string" â€” computed-only, sensitive.
# kubernetes_version: "string" â€” optional, computed/defaultable.
# local_account_disabled: "bool" â€” optional.
# location: "string" â€” required.
# name: "string" â€” required.
# node_os_upgrade_channel: "string" â€” optional.
# node_resource_group: "string" â€” optional, computed/defaultable.
# node_resource_group_id: "string" â€” computed-only.
# oidc_issuer_enabled: "bool" â€” optional.
# oidc_issuer_url: "string" â€” computed-only.
# open_service_mesh_enabled: "bool" â€” optional.
# portal_fqdn: "string" â€” computed-only.
# private_cluster_enabled: "bool" â€” optional.
# private_cluster_public_fqdn_enabled: "bool" â€” optional.
# private_dns_zone_id: "string" â€” optional, computed/defaultable.
# private_fqdn: "string" â€” computed-only.
# resource_group_name: "string" â€” required.
# role_based_access_control_enabled: "bool" â€” optional.
# run_command_enabled: "bool" â€” optional.
# sku_tier: "string" â€” optional.
# support_plan: "string" â€” optional.
# tags: ["map","string"] â€” optional.
# workload_identity_enabled: "bool" â€” optional.
# aci_connector_linux { ... } â€” nested block (list; min=0; max=1)
# aci_connector_linux.connector_identity: ["list",["object",{"client_id":"string","object_id":"string","user_assigned_identity_id":"string"}]] â€” computed-only.
# aci_connector_linux.subnet_name: "string" â€” required.
# api_server_access_profile { ... } â€” nested block (list; min=0; max=1)
# api_server_access_profile.authorized_ip_ranges: ["set","string"] â€” optional.
# api_server_access_profile.subnet_id: "string" â€” optional.
# api_server_access_profile.virtual_network_integration_enabled: "bool" â€” optional.
# auto_scaler_profile { ... } â€” nested block (list; min=0; max=1)
# auto_scaler_profile.balance_similar_node_groups: "bool" â€” optional.
# auto_scaler_profile.daemonset_eviction_for_empty_nodes_enabled: "bool" â€” optional.
# auto_scaler_profile.daemonset_eviction_for_occupied_nodes_enabled: "bool" â€” optional.
# auto_scaler_profile.empty_bulk_delete_max: "string" â€” optional, computed/defaultable.
# auto_scaler_profile.expander: "string" â€” optional.
# auto_scaler_profile.ignore_daemonsets_utilization_enabled: "bool" â€” optional.
# auto_scaler_profile.max_graceful_termination_sec: "string" â€” optional, computed/defaultable.
# auto_scaler_profile.max_node_provisioning_time: "string" â€” optional.
# auto_scaler_profile.max_unready_nodes: "number" â€” optional.
# auto_scaler_profile.max_unready_percentage: "number" â€” optional.
# auto_scaler_profile.new_pod_scale_up_delay: "string" â€” optional, computed/defaultable.
# auto_scaler_profile.scale_down_delay_after_add: "string" â€” optional, computed/defaultable.
# auto_scaler_profile.scale_down_delay_after_delete: "string" â€” optional, computed/defaultable.
# auto_scaler_profile.scale_down_delay_after_failure: "string" â€” optional, computed/defaultable.
# auto_scaler_profile.scale_down_unneeded: "string" â€” optional, computed/defaultable.
# auto_scaler_profile.scale_down_unready: "string" â€” optional, computed/defaultable.
# auto_scaler_profile.scale_down_utilization_threshold: "string" â€” optional, computed/defaultable.
# auto_scaler_profile.scan_interval: "string" â€” optional, computed/defaultable.
# auto_scaler_profile.skip_nodes_with_local_storage: "bool" â€” optional.
# auto_scaler_profile.skip_nodes_with_system_pods: "bool" â€” optional.
# azure_active_directory_role_based_access_control { ... } â€” nested block (list; min=0; max=1)
# azure_active_directory_role_based_access_control.admin_group_object_ids: ["list","string"] â€” optional.
# azure_active_directory_role_based_access_control.azure_rbac_enabled: "bool" â€” optional.
# azure_active_directory_role_based_access_control.tenant_id: "string" â€” optional, computed/defaultable.
# bootstrap_profile { ... } â€” nested block (list; min=0; max=1)
# bootstrap_profile.artifact_source: "string" â€” optional.
# bootstrap_profile.container_registry_id: "string" â€” optional.
# confidential_computing { ... } â€” nested block (list; min=0; max=1)
# confidential_computing.sgx_quote_helper_enabled: "bool" â€” required.
# default_node_pool { ... } â€” nested block (list; min=1; max=1)
# default_node_pool.auto_scaling_enabled: "bool" â€” optional.
# default_node_pool.capacity_reservation_group_id: "string" â€” optional.
# default_node_pool.fips_enabled: "bool" â€” optional.
# default_node_pool.gpu_driver: "string" â€” optional.
# default_node_pool.gpu_instance: "string" â€” optional.
# default_node_pool.host_encryption_enabled: "bool" â€” optional.
# default_node_pool.host_group_id: "string" â€” optional.
# default_node_pool.kubelet_disk_type: "string" â€” optional, computed/defaultable.
# default_node_pool.max_count: "number" â€” optional.
# default_node_pool.max_pods: "number" â€” optional, computed/defaultable.
# default_node_pool.min_count: "number" â€” optional.
# default_node_pool.name: "string" â€” required.
# default_node_pool.node_count: "number" â€” optional, computed/defaultable.
# default_node_pool.node_labels: ["map","string"] â€” optional, computed/defaultable.
# default_node_pool.node_public_ip_enabled: "bool" â€” optional.
# default_node_pool.node_public_ip_prefix_id: "string" â€” optional.
# default_node_pool.only_critical_addons_enabled: "bool" â€” optional.
# default_node_pool.orchestrator_version: "string" â€” optional, computed/defaultable.
# default_node_pool.os_disk_size_gb: "number" â€” optional, computed/defaultable.
# default_node_pool.os_disk_type: "string" â€” optional.
# default_node_pool.os_sku: "string" â€” optional, computed/defaultable.
# default_node_pool.pod_subnet_id: "string" â€” optional.
# default_node_pool.proximity_placement_group_id: "string" â€” optional.
# default_node_pool.scale_down_mode: "string" â€” optional.
# default_node_pool.snapshot_id: "string" â€” optional.
# default_node_pool.tags: ["map","string"] â€” optional.
# default_node_pool.temporary_name_for_rotation: "string" â€” optional.
# default_node_pool.type: "string" â€” optional.
# default_node_pool.ultra_ssd_enabled: "bool" â€” optional.
# default_node_pool.vm_size: "string" â€” optional, computed/defaultable.
# default_node_pool.vnet_subnet_id: "string" â€” optional.
# default_node_pool.workload_runtime: "string" â€” optional, computed/defaultable.
# default_node_pool.zones: ["set","string"] â€” optional.
# default_node_pool.kubelet_config { ... } â€” nested block (list; min=0; max=1)
# default_node_pool.kubelet_config.allowed_unsafe_sysctls: ["set","string"] â€” optional.
# default_node_pool.kubelet_config.container_log_max_line: "number" â€” optional.
# default_node_pool.kubelet_config.container_log_max_size_mb: "number" â€” optional.
# default_node_pool.kubelet_config.cpu_cfs_quota_enabled: "bool" â€” optional.
# default_node_pool.kubelet_config.cpu_cfs_quota_period: "string" â€” optional.
# default_node_pool.kubelet_config.cpu_manager_policy: "string" â€” optional.
# default_node_pool.kubelet_config.image_gc_high_threshold: "number" â€” optional.
# default_node_pool.kubelet_config.image_gc_low_threshold: "number" â€” optional.
# default_node_pool.kubelet_config.pod_max_pid: "number" â€” optional.
# default_node_pool.kubelet_config.topology_manager_policy: "string" â€” optional.
# default_node_pool.linux_os_config { ... } â€” nested block (list; min=0; max=1)
# default_node_pool.linux_os_config.swap_file_size_mb: "number" â€” optional.
# default_node_pool.linux_os_config.transparent_huge_page: "string" â€” optional, computed/defaultable.
# default_node_pool.linux_os_config.transparent_huge_page_defrag: "string" â€” optional.
# default_node_pool.linux_os_config.transparent_huge_page_enabled: "string" â€” optional, computed/defaultable, deprecated.
# default_node_pool.linux_os_config.sysctl_config { ... } â€” nested block (list; min=0; max=1)
# default_node_pool.linux_os_config.sysctl_config.fs_aio_max_nr: "number" â€” optional.
# default_node_pool.linux_os_config.sysctl_config.fs_file_max: "number" â€” optional.
# default_node_pool.linux_os_config.sysctl_config.fs_inotify_max_user_watches: "number" â€” optional.
# default_node_pool.linux_os_config.sysctl_config.fs_nr_open: "number" â€” optional.
# default_node_pool.linux_os_config.sysctl_config.kernel_threads_max: "number" â€” optional.
# default_node_pool.linux_os_config.sysctl_config.net_core_netdev_max_backlog: "number" â€” optional.
# default_node_pool.linux_os_config.sysctl_config.net_core_optmem_max: "number" â€” optional.
# default_node_pool.linux_os_config.sysctl_config.net_core_rmem_default: "number" â€” optional.
# default_node_pool.linux_os_config.sysctl_config.net_core_rmem_max: "number" â€” optional.
# default_node_pool.linux_os_config.sysctl_config.net_core_somaxconn: "number" â€” optional.
# default_node_pool.linux_os_config.sysctl_config.net_core_wmem_default: "number" â€” optional.
# default_node_pool.linux_os_config.sysctl_config.net_core_wmem_max: "number" â€” optional.
# default_node_pool.linux_os_config.sysctl_config.net_ipv4_ip_local_port_range_max: "number" â€” optional.
# default_node_pool.linux_os_config.sysctl_config.net_ipv4_ip_local_port_range_min: "number" â€” optional.
# default_node_pool.linux_os_config.sysctl_config.net_ipv4_neigh_default_gc_thresh1: "number" â€” optional.
# default_node_pool.linux_os_config.sysctl_config.net_ipv4_neigh_default_gc_thresh2: "number" â€” optional.
# default_node_pool.linux_os_config.sysctl_config.net_ipv4_neigh_default_gc_thresh3: "number" â€” optional.
# default_node_pool.linux_os_config.sysctl_config.net_ipv4_tcp_fin_timeout: "number" â€” optional.
# default_node_pool.linux_os_config.sysctl_config.net_ipv4_tcp_keepalive_intvl: "number" â€” optional.
# default_node_pool.linux_os_config.sysctl_config.net_ipv4_tcp_keepalive_probes: "number" â€” optional.
# default_node_pool.linux_os_config.sysctl_config.net_ipv4_tcp_keepalive_time: "number" â€” optional.
# default_node_pool.linux_os_config.sysctl_config.net_ipv4_tcp_max_syn_backlog: "number" â€” optional.
# default_node_pool.linux_os_config.sysctl_config.net_ipv4_tcp_max_tw_buckets: "number" â€” optional.
# default_node_pool.linux_os_config.sysctl_config.net_ipv4_tcp_tw_reuse: "bool" â€” optional.
# default_node_pool.linux_os_config.sysctl_config.net_netfilter_nf_conntrack_buckets: "number" â€” optional.
# default_node_pool.linux_os_config.sysctl_config.net_netfilter_nf_conntrack_max: "number" â€” optional.
# default_node_pool.linux_os_config.sysctl_config.vm_max_map_count: "number" â€” optional.
# default_node_pool.linux_os_config.sysctl_config.vm_swappiness: "number" â€” optional.
# default_node_pool.linux_os_config.sysctl_config.vm_vfs_cache_pressure: "number" â€” optional.
# default_node_pool.node_network_profile { ... } â€” nested block (list; min=0; max=1)
# default_node_pool.node_network_profile.application_security_group_ids: ["list","string"] â€” optional.
# default_node_pool.node_network_profile.node_public_ip_tags: ["map","string"] â€” optional.
# default_node_pool.node_network_profile.allowed_host_ports { ... } â€” nested block (list; min=0; max=unspecified)
# default_node_pool.node_network_profile.allowed_host_ports.port_end: "number" â€” optional.
# default_node_pool.node_network_profile.allowed_host_ports.port_start: "number" â€” optional.
# default_node_pool.node_network_profile.allowed_host_ports.protocol: "string" â€” optional.
# default_node_pool.upgrade_settings { ... } â€” nested block (list; min=0; max=1)
# default_node_pool.upgrade_settings.drain_timeout_in_minutes: "number" â€” optional.
# default_node_pool.upgrade_settings.max_surge: "string" â€” required.
# default_node_pool.upgrade_settings.node_soak_duration_in_minutes: "number" â€” optional.
# default_node_pool.upgrade_settings.undrainable_node_behavior: "string" â€” optional.
# http_proxy_config { ... } â€” nested block (list; min=0; max=1)
# http_proxy_config.http_proxy: "string" â€” optional.
# http_proxy_config.https_proxy: "string" â€” optional.
# http_proxy_config.no_proxy: ["set","string"] â€” optional.
# http_proxy_config.trusted_ca: "string" â€” optional, sensitive.
# identity { ... } â€” nested block (list; min=0; max=1)
# identity.identity_ids: ["set","string"] â€” optional.
# identity.principal_id: "string" â€” computed-only.
# identity.tenant_id: "string" â€” computed-only.
# identity.type: "string" â€” required.
# ingress_application_gateway { ... } â€” nested block (list; min=0; max=1)
# ingress_application_gateway.effective_gateway_id: "string" â€” computed-only.
# ingress_application_gateway.gateway_id: "string" â€” optional.
# ingress_application_gateway.gateway_name: "string" â€” optional.
# ingress_application_gateway.ingress_application_gateway_identity: ["list",["object",{"client_id":"string","object_id":"string","user_assigned_identity_id":"string"}]] â€” computed-only.
# ingress_application_gateway.subnet_cidr: "string" â€” optional.
# ingress_application_gateway.subnet_id: "string" â€” optional.
# key_management_service { ... } â€” nested block (list; min=0; max=1)
# key_management_service.key_vault_key_id: "string" â€” required.
# key_management_service.key_vault_network_access: "string" â€” optional.
# key_vault_secrets_provider { ... } â€” nested block (list; min=0; max=1)
# key_vault_secrets_provider.secret_identity: ["list",["object",{"client_id":"string","object_id":"string","user_assigned_identity_id":"string"}]] â€” computed-only.
# key_vault_secrets_provider.secret_rotation_enabled: "bool" â€” optional.
# key_vault_secrets_provider.secret_rotation_interval: "string" â€” optional.
# kubelet_identity { ... } â€” nested block (list; min=0; max=1)
# kubelet_identity.client_id: "string" â€” optional, computed/defaultable.
# kubelet_identity.object_id: "string" â€” optional, computed/defaultable.
# kubelet_identity.user_assigned_identity_id: "string" â€” optional, computed/defaultable.
# linux_profile { ... } â€” nested block (list; min=0; max=1)
# linux_profile.admin_username: "string" â€” required.
# linux_profile.ssh_key { ... } â€” nested block (list; min=1; max=1)
# linux_profile.ssh_key.key_data: "string" â€” required.
# maintenance_window { ... } â€” nested block (list; min=0; max=1)
# maintenance_window.allowed { ... } â€” nested block (set; min=0; max=unspecified)
# maintenance_window.allowed.day: "string" â€” required.
# maintenance_window.allowed.hours: ["set","number"] â€” required.
# maintenance_window.not_allowed { ... } â€” nested block (set; min=0; max=unspecified)
# maintenance_window.not_allowed.end: "string" â€” required.
# maintenance_window.not_allowed.start: "string" â€” required.
# maintenance_window_auto_upgrade { ... } â€” nested block (list; min=0; max=1)
# maintenance_window_auto_upgrade.day_of_month: "number" â€” optional.
# maintenance_window_auto_upgrade.day_of_week: "string" â€” optional.
# maintenance_window_auto_upgrade.duration: "number" â€” required.
# maintenance_window_auto_upgrade.frequency: "string" â€” required.
# maintenance_window_auto_upgrade.interval: "number" â€” required.
# maintenance_window_auto_upgrade.start_date: "string" â€” optional, computed/defaultable.
# maintenance_window_auto_upgrade.start_time: "string" â€” optional.
# maintenance_window_auto_upgrade.utc_offset: "string" â€” optional.
# maintenance_window_auto_upgrade.week_index: "string" â€” optional.
# maintenance_window_auto_upgrade.not_allowed { ... } â€” nested block (set; min=0; max=unspecified)
# maintenance_window_auto_upgrade.not_allowed.end: "string" â€” required.
# maintenance_window_auto_upgrade.not_allowed.start: "string" â€” required.
# maintenance_window_node_os { ... } â€” nested block (list; min=0; max=1)
# maintenance_window_node_os.day_of_month: "number" â€” optional.
# maintenance_window_node_os.day_of_week: "string" â€” optional.
# maintenance_window_node_os.duration: "number" â€” required.
# maintenance_window_node_os.frequency: "string" â€” required.
# maintenance_window_node_os.interval: "number" â€” required.
# maintenance_window_node_os.start_date: "string" â€” optional, computed/defaultable.
# maintenance_window_node_os.start_time: "string" â€” optional.
# maintenance_window_node_os.utc_offset: "string" â€” optional.
# maintenance_window_node_os.week_index: "string" â€” optional.
# maintenance_window_node_os.not_allowed { ... } â€” nested block (set; min=0; max=unspecified)
# maintenance_window_node_os.not_allowed.end: "string" â€” required.
# maintenance_window_node_os.not_allowed.start: "string" â€” required.
# microsoft_defender { ... } â€” nested block (list; min=0; max=1)
# microsoft_defender.log_analytics_workspace_id: "string" â€” required.
# monitor_metrics { ... } â€” nested block (list; min=0; max=1)
# monitor_metrics.annotations_allowed: "string" â€” optional.
# monitor_metrics.labels_allowed: "string" â€” optional.
# network_profile { ... } â€” nested block (list; min=0; max=1)
# network_profile.dns_service_ip: "string" â€” optional, computed/defaultable.
# network_profile.ip_versions: ["list","string"] â€” optional, computed/defaultable.
# network_profile.load_balancer_sku: "string" â€” optional.
# network_profile.network_data_plane: "string" â€” optional.
# network_profile.network_mode: "string" â€” optional, computed/defaultable.
# network_profile.network_plugin: "string" â€” required.
# network_profile.network_plugin_mode: "string" â€” optional.
# network_profile.network_policy: "string" â€” optional, computed/defaultable.
# network_profile.outbound_type: "string" â€” optional.
# network_profile.pod_cidr: "string" â€” optional, computed/defaultable.
# network_profile.pod_cidrs: ["list","string"] â€” optional, computed/defaultable.
# network_profile.service_cidr: "string" â€” optional, computed/defaultable.
# network_profile.service_cidrs: ["list","string"] â€” optional, computed/defaultable.
# network_profile.advanced_networking { ... } â€” nested block (list; min=0; max=1)
# network_profile.advanced_networking.observability_enabled: "bool" â€” optional.
# network_profile.advanced_networking.security_enabled: "bool" â€” optional.
# network_profile.load_balancer_profile { ... } â€” nested block (list; min=0; max=1)
# network_profile.load_balancer_profile.backend_pool_type: "string" â€” optional.
# network_profile.load_balancer_profile.effective_outbound_ips: ["set","string"] â€” computed-only.
# network_profile.load_balancer_profile.idle_timeout_in_minutes: "number" â€” optional.
# network_profile.load_balancer_profile.managed_outbound_ip_count: "number" â€” optional, computed/defaultable.
# network_profile.load_balancer_profile.managed_outbound_ipv6_count: "number" â€” optional, computed/defaultable.
# network_profile.load_balancer_profile.outbound_ip_address_ids: ["set","string"] â€” optional.
# network_profile.load_balancer_profile.outbound_ip_prefix_ids: ["set","string"] â€” optional.
# network_profile.load_balancer_profile.outbound_ports_allocated: "number" â€” optional.
# network_profile.nat_gateway_profile { ... } â€” nested block (list; min=0; max=1)
# network_profile.nat_gateway_profile.effective_outbound_ips: ["set","string"] â€” computed-only.
# network_profile.nat_gateway_profile.idle_timeout_in_minutes: "number" â€” optional.
# network_profile.nat_gateway_profile.managed_outbound_ip_count: "number" â€” optional, computed/defaultable.
# node_provisioning_profile { ... } â€” nested block (list; min=0; max=1)
# node_provisioning_profile.default_node_pools: "string" â€” optional.
# node_provisioning_profile.mode: "string" â€” optional.
# oms_agent { ... } â€” nested block (list; min=0; max=1)
# oms_agent.log_analytics_workspace_id: "string" â€” required.
# oms_agent.msi_auth_for_monitoring_enabled: "bool" â€” optional.
# oms_agent.oms_agent_identity: ["list",["object",{"client_id":"string","object_id":"string","user_assigned_identity_id":"string"}]] â€” computed-only.
# service_mesh_profile { ... } â€” nested block (list; min=0; max=1)
# service_mesh_profile.external_ingress_gateway_enabled: "bool" â€” optional.
# service_mesh_profile.internal_ingress_gateway_enabled: "bool" â€” optional.
# service_mesh_profile.mode: "string" â€” required.
# service_mesh_profile.revisions: ["list","string"] â€” required.
# service_mesh_profile.certificate_authority { ... } â€” nested block (list; min=0; max=1)
# service_mesh_profile.certificate_authority.cert_chain_object_name: "string" â€” required.
# service_mesh_profile.certificate_authority.cert_object_name: "string" â€” required.
# service_mesh_profile.certificate_authority.key_object_name: "string" â€” required.
# service_mesh_profile.certificate_authority.key_vault_id: "string" â€” required.
# service_mesh_profile.certificate_authority.root_cert_object_name: "string" â€” required.
# service_principal { ... } â€” nested block (list; min=0; max=1)
# service_principal.client_id: "string" â€” required.
# service_principal.client_secret: "string" â€” required, sensitive.
# storage_profile { ... } â€” nested block (list; min=0; max=1)
# storage_profile.blob_driver_enabled: "bool" â€” optional.
# storage_profile.disk_driver_enabled: "bool" â€” optional.
# storage_profile.file_driver_enabled: "bool" â€” optional.
# storage_profile.snapshot_controller_enabled: "bool" â€” optional.
# timeouts { ... } â€” nested block (single; min=0; max=unspecified)
# timeouts.create: "string" â€” optional.
# timeouts.delete: "string" â€” optional.
# timeouts.read: "string" â€” optional.
# timeouts.update: "string" â€” optional.
# upgrade_override { ... } â€” nested block (list; min=0; max=1)
# upgrade_override.effective_until: "string" â€” optional.
# upgrade_override.force_upgrade_enabled: "bool" â€” required.
# web_app_routing { ... } â€” nested block (list; min=0; max=1)
# web_app_routing.default_nginx_controller: "string" â€” optional.
# web_app_routing.dns_zone_ids: ["list","string"] â€” required.
# web_app_routing.web_app_routing_identity: ["list",["object",{"client_id":"string","object_id":"string","user_assigned_identity_id":"string"}]] â€” computed-only.
# windows_profile { ... } â€” nested block (list; min=0; max=1)
# windows_profile.admin_password: "string" â€” required, sensitive.
# windows_profile.admin_username: "string" â€” required.
# windows_profile.license: "string" â€” optional.
# windows_profile.gmsa { ... } â€” nested block (list; min=0; max=1)
# windows_profile.gmsa.dns_server: "string" â€” required.
# windows_profile.gmsa.root_domain: "string" â€” required.
# workload_autoscaler_profile { ... } â€” nested block (list; min=0; max=1)
# workload_autoscaler_profile.keda_enabled: "bool" â€” optional.
# workload_autoscaler_profile.vertical_pod_autoscaler_enabled: "bool" â€” optional.
