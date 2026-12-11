# azurerm_kubernetes_cluster_node_pool: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `auto_scaling_enabled` | `"bool"` | optional | See provider docs |
| `capacity_reservation_group_id` | `"string"` | optional | See provider docs |
| `eviction_policy` | `"string"` | optional | See provider docs |
| `fips_enabled` | `"bool"` | optional | See provider docs |
| `gpu_driver` | `"string"` | optional | See provider docs |
| `gpu_instance` | `"string"` | optional | See provider docs |
| `host_encryption_enabled` | `"bool"` | optional | See provider docs |
| `host_group_id` | `"string"` | optional | See provider docs |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `kubelet_disk_type` | `"string"` | optional, computed/defaultable | See provider docs |
| `kubernetes_cluster_id` | `"string"` | required | See provider docs |
| `max_count` | `"number"` | optional | See provider docs |
| `max_pods` | `"number"` | optional, computed/defaultable | See provider docs |
| `min_count` | `"number"` | optional | See provider docs |
| `mode` | `"string"` | optional | See provider docs |
| `name` | `"string"` | required | See provider docs |
| `node_count` | `"number"` | optional, computed/defaultable | See provider docs |
| `node_labels` | `["map","string"]` | optional, computed/defaultable | See provider docs |
| `node_public_ip_enabled` | `"bool"` | optional | See provider docs |
| `node_public_ip_prefix_id` | `"string"` | optional | See provider docs |
| `node_taints` | `["list","string"]` | optional | See provider docs |
| `orchestrator_version` | `"string"` | optional, computed/defaultable | See provider docs |
| `os_disk_size_gb` | `"number"` | optional, computed/defaultable | See provider docs |
| `os_disk_type` | `"string"` | optional | See provider docs |
| `os_sku` | `"string"` | optional, computed/defaultable | See provider docs |
| `os_type` | `"string"` | optional | See provider docs |
| `pod_subnet_id` | `"string"` | optional | See provider docs |
| `priority` | `"string"` | optional | See provider docs |
| `proximity_placement_group_id` | `"string"` | optional | See provider docs |
| `scale_down_mode` | `"string"` | optional | See provider docs |
| `snapshot_id` | `"string"` | optional | See provider docs |
| `spot_max_price` | `"number"` | optional | See provider docs |
| `tags` | `["map","string"]` | optional | See provider docs |
| `temporary_name_for_rotation` | `"string"` | optional | See provider docs |
| `ultra_ssd_enabled` | `"bool"` | optional | See provider docs |
| `vm_size` | `"string"` | optional, computed/defaultable | See provider docs |
| `vnet_subnet_id` | `"string"` | optional | See provider docs |
| `workload_runtime` | `"string"` | optional | See provider docs |
| `zones` | `["set","string"]` | optional | See provider docs |
| `kubelet_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `kubelet_config.allowed_unsafe_sysctls` | `["set","string"]` | optional | See provider docs |
| `kubelet_config.container_log_max_line` | `"number"` | optional | See provider docs |
| `kubelet_config.container_log_max_size_mb` | `"number"` | optional | See provider docs |
| `kubelet_config.cpu_cfs_quota_enabled` | `"bool"` | optional | See provider docs |
| `kubelet_config.cpu_cfs_quota_period` | `"string"` | optional | See provider docs |
| `kubelet_config.cpu_manager_policy` | `"string"` | optional | See provider docs |
| `kubelet_config.image_gc_high_threshold` | `"number"` | optional | See provider docs |
| `kubelet_config.image_gc_low_threshold` | `"number"` | optional | See provider docs |
| `kubelet_config.pod_max_pid` | `"number"` | optional | See provider docs |
| `kubelet_config.topology_manager_policy` | `"string"` | optional | See provider docs |
| `linux_os_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `linux_os_config.swap_file_size_mb` | `"number"` | optional | See provider docs |
| `linux_os_config.transparent_huge_page` | `"string"` | optional, computed/defaultable | See provider docs |
| `linux_os_config.transparent_huge_page_defrag` | `"string"` | optional | See provider docs |
| `linux_os_config.transparent_huge_page_enabled` | `"string"` | optional, computed/defaultable, deprecated | See provider docs |
| `linux_os_config.sysctl_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `linux_os_config.sysctl_config.fs_aio_max_nr` | `"number"` | optional | See provider docs |
| `linux_os_config.sysctl_config.fs_file_max` | `"number"` | optional | See provider docs |
| `linux_os_config.sysctl_config.fs_inotify_max_user_watches` | `"number"` | optional | See provider docs |
| `linux_os_config.sysctl_config.fs_nr_open` | `"number"` | optional | See provider docs |
| `linux_os_config.sysctl_config.kernel_threads_max` | `"number"` | optional | See provider docs |
| `linux_os_config.sysctl_config.net_core_netdev_max_backlog` | `"number"` | optional | See provider docs |
| `linux_os_config.sysctl_config.net_core_optmem_max` | `"number"` | optional | See provider docs |
| `linux_os_config.sysctl_config.net_core_rmem_default` | `"number"` | optional | See provider docs |
| `linux_os_config.sysctl_config.net_core_rmem_max` | `"number"` | optional | See provider docs |
| `linux_os_config.sysctl_config.net_core_somaxconn` | `"number"` | optional | See provider docs |
| `linux_os_config.sysctl_config.net_core_wmem_default` | `"number"` | optional | See provider docs |
| `linux_os_config.sysctl_config.net_core_wmem_max` | `"number"` | optional | See provider docs |
| `linux_os_config.sysctl_config.net_ipv4_ip_local_port_range_max` | `"number"` | optional | See provider docs |
| `linux_os_config.sysctl_config.net_ipv4_ip_local_port_range_min` | `"number"` | optional | See provider docs |
| `linux_os_config.sysctl_config.net_ipv4_neigh_default_gc_thresh1` | `"number"` | optional | See provider docs |
| `linux_os_config.sysctl_config.net_ipv4_neigh_default_gc_thresh2` | `"number"` | optional | See provider docs |
| `linux_os_config.sysctl_config.net_ipv4_neigh_default_gc_thresh3` | `"number"` | optional | See provider docs |
| `linux_os_config.sysctl_config.net_ipv4_tcp_fin_timeout` | `"number"` | optional | See provider docs |
| `linux_os_config.sysctl_config.net_ipv4_tcp_keepalive_intvl` | `"number"` | optional | See provider docs |
| `linux_os_config.sysctl_config.net_ipv4_tcp_keepalive_probes` | `"number"` | optional | See provider docs |
| `linux_os_config.sysctl_config.net_ipv4_tcp_keepalive_time` | `"number"` | optional | See provider docs |
| `linux_os_config.sysctl_config.net_ipv4_tcp_max_syn_backlog` | `"number"` | optional | See provider docs |
| `linux_os_config.sysctl_config.net_ipv4_tcp_max_tw_buckets` | `"number"` | optional | See provider docs |
| `linux_os_config.sysctl_config.net_ipv4_tcp_tw_reuse` | `"bool"` | optional | See provider docs |
| `linux_os_config.sysctl_config.net_netfilter_nf_conntrack_buckets` | `"number"` | optional | See provider docs |
| `linux_os_config.sysctl_config.net_netfilter_nf_conntrack_max` | `"number"` | optional | See provider docs |
| `linux_os_config.sysctl_config.vm_max_map_count` | `"number"` | optional | See provider docs |
| `linux_os_config.sysctl_config.vm_swappiness` | `"number"` | optional | See provider docs |
| `linux_os_config.sysctl_config.vm_vfs_cache_pressure` | `"number"` | optional | See provider docs |
| `node_network_profile` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_network_profile.application_security_group_ids` | `["list","string"]` | optional | See provider docs |
| `node_network_profile.node_public_ip_tags` | `["map","string"]` | optional | See provider docs |
| `node_network_profile.allowed_host_ports` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `node_network_profile.allowed_host_ports.port_end` | `"number"` | optional | See provider docs |
| `node_network_profile.allowed_host_ports.port_start` | `"number"` | optional | See provider docs |
| `node_network_profile.allowed_host_ports.protocol` | `"string"` | optional | See provider docs |
| `timeouts` | nested block | single; min=0; max=unspecified | Consult provider docs for interactions |
| `timeouts.create` | `"string"` | optional | See provider docs |
| `timeouts.delete` | `"string"` | optional | See provider docs |
| `timeouts.read` | `"string"` | optional | See provider docs |
| `timeouts.update` | `"string"` | optional | See provider docs |
| `upgrade_settings` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `upgrade_settings.drain_timeout_in_minutes` | `"number"` | optional | See provider docs |
| `upgrade_settings.max_surge` | `"string"` | optional | See provider docs |
| `upgrade_settings.max_unavailable` | `"string"` | optional | See provider docs |
| `upgrade_settings.node_soak_duration_in_minutes` | `"number"` | optional | See provider docs |
| `upgrade_settings.undrainable_node_behavior` | `"string"` | optional | See provider docs |
| `windows_profile` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `windows_profile.outbound_nat_enabled` | `"bool"` | optional | See provider docs |
