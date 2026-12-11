# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# auto_scaling_enabled: "bool" â€” optional.
# capacity_reservation_group_id: "string" â€” optional.
# eviction_policy: "string" â€” optional.
# fips_enabled: "bool" â€” optional.
# gpu_driver: "string" â€” optional.
# gpu_instance: "string" â€” optional.
# host_encryption_enabled: "bool" â€” optional.
# host_group_id: "string" â€” optional.
# id: "string" â€” optional, computed/defaultable.
# kubelet_disk_type: "string" â€” optional, computed/defaultable.
# kubernetes_cluster_id: "string" â€” required.
# max_count: "number" â€” optional.
# max_pods: "number" â€” optional, computed/defaultable.
# min_count: "number" â€” optional.
# mode: "string" â€” optional.
# name: "string" â€” required.
# node_count: "number" â€” optional, computed/defaultable.
# node_labels: ["map","string"] â€” optional, computed/defaultable.
# node_public_ip_enabled: "bool" â€” optional.
# node_public_ip_prefix_id: "string" â€” optional.
# node_taints: ["list","string"] â€” optional.
# orchestrator_version: "string" â€” optional, computed/defaultable.
# os_disk_size_gb: "number" â€” optional, computed/defaultable.
# os_disk_type: "string" â€” optional.
# os_sku: "string" â€” optional, computed/defaultable.
# os_type: "string" â€” optional.
# pod_subnet_id: "string" â€” optional.
# priority: "string" â€” optional.
# proximity_placement_group_id: "string" â€” optional.
# scale_down_mode: "string" â€” optional.
# snapshot_id: "string" â€” optional.
# spot_max_price: "number" â€” optional.
# tags: ["map","string"] â€” optional.
# temporary_name_for_rotation: "string" â€” optional.
# ultra_ssd_enabled: "bool" â€” optional.
# vm_size: "string" â€” optional, computed/defaultable.
# vnet_subnet_id: "string" â€” optional.
# workload_runtime: "string" â€” optional.
# zones: ["set","string"] â€” optional.
# kubelet_config { ... } â€” nested block (list; min=0; max=1)
# kubelet_config.allowed_unsafe_sysctls: ["set","string"] â€” optional.
# kubelet_config.container_log_max_line: "number" â€” optional.
# kubelet_config.container_log_max_size_mb: "number" â€” optional.
# kubelet_config.cpu_cfs_quota_enabled: "bool" â€” optional.
# kubelet_config.cpu_cfs_quota_period: "string" â€” optional.
# kubelet_config.cpu_manager_policy: "string" â€” optional.
# kubelet_config.image_gc_high_threshold: "number" â€” optional.
# kubelet_config.image_gc_low_threshold: "number" â€” optional.
# kubelet_config.pod_max_pid: "number" â€” optional.
# kubelet_config.topology_manager_policy: "string" â€” optional.
# linux_os_config { ... } â€” nested block (list; min=0; max=1)
# linux_os_config.swap_file_size_mb: "number" â€” optional.
# linux_os_config.transparent_huge_page: "string" â€” optional, computed/defaultable.
# linux_os_config.transparent_huge_page_defrag: "string" â€” optional.
# linux_os_config.transparent_huge_page_enabled: "string" â€” optional, computed/defaultable, deprecated.
# linux_os_config.sysctl_config { ... } â€” nested block (list; min=0; max=1)
# linux_os_config.sysctl_config.fs_aio_max_nr: "number" â€” optional.
# linux_os_config.sysctl_config.fs_file_max: "number" â€” optional.
# linux_os_config.sysctl_config.fs_inotify_max_user_watches: "number" â€” optional.
# linux_os_config.sysctl_config.fs_nr_open: "number" â€” optional.
# linux_os_config.sysctl_config.kernel_threads_max: "number" â€” optional.
# linux_os_config.sysctl_config.net_core_netdev_max_backlog: "number" â€” optional.
# linux_os_config.sysctl_config.net_core_optmem_max: "number" â€” optional.
# linux_os_config.sysctl_config.net_core_rmem_default: "number" â€” optional.
# linux_os_config.sysctl_config.net_core_rmem_max: "number" â€” optional.
# linux_os_config.sysctl_config.net_core_somaxconn: "number" â€” optional.
# linux_os_config.sysctl_config.net_core_wmem_default: "number" â€” optional.
# linux_os_config.sysctl_config.net_core_wmem_max: "number" â€” optional.
# linux_os_config.sysctl_config.net_ipv4_ip_local_port_range_max: "number" â€” optional.
# linux_os_config.sysctl_config.net_ipv4_ip_local_port_range_min: "number" â€” optional.
# linux_os_config.sysctl_config.net_ipv4_neigh_default_gc_thresh1: "number" â€” optional.
# linux_os_config.sysctl_config.net_ipv4_neigh_default_gc_thresh2: "number" â€” optional.
# linux_os_config.sysctl_config.net_ipv4_neigh_default_gc_thresh3: "number" â€” optional.
# linux_os_config.sysctl_config.net_ipv4_tcp_fin_timeout: "number" â€” optional.
# linux_os_config.sysctl_config.net_ipv4_tcp_keepalive_intvl: "number" â€” optional.
# linux_os_config.sysctl_config.net_ipv4_tcp_keepalive_probes: "number" â€” optional.
# linux_os_config.sysctl_config.net_ipv4_tcp_keepalive_time: "number" â€” optional.
# linux_os_config.sysctl_config.net_ipv4_tcp_max_syn_backlog: "number" â€” optional.
# linux_os_config.sysctl_config.net_ipv4_tcp_max_tw_buckets: "number" â€” optional.
# linux_os_config.sysctl_config.net_ipv4_tcp_tw_reuse: "bool" â€” optional.
# linux_os_config.sysctl_config.net_netfilter_nf_conntrack_buckets: "number" â€” optional.
# linux_os_config.sysctl_config.net_netfilter_nf_conntrack_max: "number" â€” optional.
# linux_os_config.sysctl_config.vm_max_map_count: "number" â€” optional.
# linux_os_config.sysctl_config.vm_swappiness: "number" â€” optional.
# linux_os_config.sysctl_config.vm_vfs_cache_pressure: "number" â€” optional.
# node_network_profile { ... } â€” nested block (list; min=0; max=1)
# node_network_profile.application_security_group_ids: ["list","string"] â€” optional.
# node_network_profile.node_public_ip_tags: ["map","string"] â€” optional.
# node_network_profile.allowed_host_ports { ... } â€” nested block (list; min=0; max=unspecified)
# node_network_profile.allowed_host_ports.port_end: "number" â€” optional.
# node_network_profile.allowed_host_ports.port_start: "number" â€” optional.
# node_network_profile.allowed_host_ports.protocol: "string" â€” optional.
# timeouts { ... } â€” nested block (single; min=0; max=unspecified)
# timeouts.create: "string" â€” optional.
# timeouts.delete: "string" â€” optional.
# timeouts.read: "string" â€” optional.
# timeouts.update: "string" â€” optional.
# upgrade_settings { ... } â€” nested block (list; min=0; max=1)
# upgrade_settings.drain_timeout_in_minutes: "number" â€” optional.
# upgrade_settings.max_surge: "string" â€” optional.
# upgrade_settings.max_unavailable: "string" â€” optional.
# upgrade_settings.node_soak_duration_in_minutes: "number" â€” optional.
# upgrade_settings.undrainable_node_behavior: "string" â€” optional.
# windows_profile { ... } â€” nested block (list; min=0; max=1)
# windows_profile.outbound_nat_enabled: "bool" â€” optional.
