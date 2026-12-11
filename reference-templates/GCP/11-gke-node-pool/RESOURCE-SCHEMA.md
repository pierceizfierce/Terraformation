# google_container_node_pool: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `cluster` | `"string"` | required | The cluster to create the node pool for. Cluster must be present in location provided for zonal clusters. |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `initial_node_count` | `"number"` | optional, computed/defaultable | The initial number of nodes for the pool. In regional or multi-zonal clusters, this is the number of nodes per zone. Changing this will force recreation of the resource. |
| `instance_group_urls` | `["list","string"]` | computed-only | The resource URLs of the managed instance groups associated with this node pool. |
| `location` | `"string"` | optional, computed/defaultable | The location (region or zone) of the cluster. |
| `managed_instance_group_urls` | `["list","string"]` | computed-only | List of instance group URLs which have been assigned to this node pool. |
| `max_pods_per_node` | `"number"` | optional, computed/defaultable | The maximum number of pods per node in this node pool. Note that this does not work on node pools which are "route-based" - that is, node pools belonging to clusters that do not have IP Aliasing enabled. |
| `name` | `"string"` | optional, computed/defaultable | The name of the node pool. If left blank, Terraform will auto-generate a unique name. |
| `name_prefix` | `"string"` | optional, computed/defaultable | Creates a unique name for the node pool beginning with the specified prefix. Conflicts with name. |
| `node_count` | `"number"` | optional, computed/defaultable | The number of nodes per instance group. This field can be used to update the number of nodes per instance group but should not be used alongside autoscaling. |
| `node_locations` | `["set","string"]` | optional, computed/defaultable | The list of zones in which the node pool's nodes should be located. Nodes must be in the region of their regional cluster or in the same region as their cluster's zone for zonal clusters. If unspecified, the cluster-level node_locations will be used. |
| `operation` | `"string"` | computed-only | See provider docs |
| `project` | `"string"` | optional, computed/defaultable | The ID of the project in which to create the node pool. If blank, the provider-configured project will be used. |
| `version` | `"string"` | optional, computed/defaultable | The Kubernetes version for the nodes in this pool. Note that if this field and auto_upgrade are both specified, they will fight each other for what the node version should be, so setting both is highly discouraged. While a fuzzy version can be specified, it's recommended that you specify explicit versions as Terraform will see spurious diffs when fuzzy versions are used. See the google_container_engine_versions data source's version_prefix field to approximate fuzzy versions in a Terraform-compatible way. |
| `autoscaling` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `autoscaling.location_policy` | `"string"` | optional, computed/defaultable | Location policy specifies the algorithm used when scaling-up the node pool. "BALANCED" - Is a best effort policy that aims to balance the sizes of available zones. "ANY" - Instructs the cluster autoscaler to prioritize utilization of unused reservations, and reduces preemption risk for Spot VMs. |
| `autoscaling.max_node_count` | `"number"` | optional | Maximum number of nodes per zone in the node pool. Must be >= min_node_count. Cannot be used with total limits. |
| `autoscaling.min_node_count` | `"number"` | optional | Minimum number of nodes per zone in the node pool. Must be >=0 and <= max_node_count. Cannot be used with total limits. |
| `autoscaling.total_max_node_count` | `"number"` | optional | Maximum number of all nodes in the node pool. Must be >= total_min_node_count. Cannot be used with per zone limits. |
| `autoscaling.total_min_node_count` | `"number"` | optional | Minimum number of all nodes in the node pool. Must be >=0 and <= total_max_node_count. Cannot be used with per zone limits. |
| `management` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `management.auto_repair` | `"bool"` | optional | Whether the nodes will be automatically repaired. Enabled by default. |
| `management.auto_upgrade` | `"bool"` | optional | Whether the nodes will be automatically upgraded. Enabled by default. |
| `network_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `network_config.create_pod_range` | `"bool"` | optional | Whether to create a new range for pod IPs in this node pool. Defaults are provided for pod_range and pod_ipv4_cidr_block if they are not specified. |
| `network_config.enable_private_nodes` | `"bool"` | optional, computed/defaultable | Whether nodes have internal IP addresses only. |
| `network_config.pod_ipv4_cidr_block` | `"string"` | optional, computed/defaultable | The IP address range for pod IPs in this node pool. Only applicable if create_pod_range is true. Set to blank to have a range chosen with the default size. Set to /netmask (e.g. /14) to have a range chosen with a specific netmask. Set to a CIDR notation (e.g. 10.96.0.0/14) to pick a specific range to use. |
| `network_config.pod_range` | `"string"` | optional, computed/defaultable | The ID of the secondary range for pod IPs. If create_pod_range is true, this ID is used for the new range. If create_pod_range is false, uses an existing secondary range with this ID. |
| `network_config.subnetwork` | `"string"` | computed-only | The subnetwork path for the node pool. Format: projects/{project}/regions/{region}/subnetworks/{subnetwork} . If the cluster is associated with multiple subnetworks, the subnetwork for the node pool is picked based on the IP utilization during node pool creation and is immutable. |
| `network_config.additional_node_network_configs` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `network_config.additional_node_network_configs.network` | `"string"` | optional | Name of the VPC where the additional interface belongs. |
| `network_config.additional_node_network_configs.subnetwork` | `"string"` | optional | Name of the subnetwork where the additional interface belongs. |
| `network_config.additional_pod_network_configs` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `network_config.additional_pod_network_configs.max_pods_per_node` | `"number"` | optional, computed/defaultable | The maximum number of pods per node which use this pod network. |
| `network_config.additional_pod_network_configs.secondary_pod_range` | `"string"` | optional | The name of the secondary range on the subnet which provides IP address for this pod range. |
| `network_config.additional_pod_network_configs.subnetwork` | `"string"` | optional | Name of the subnetwork where the additional pod network belongs. |
| `network_config.network_performance_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `network_config.network_performance_config.total_egress_bandwidth_tier` | `"string"` | required | Specifies the total network bandwidth tier for the NodePool. [Valid values](https://cloud.google.com/kubernetes-engine/docs/reference/rest/v1/projects.locations.clusters.nodePools#NodePool.Tier) include: "TIER_1" and "TIER_UNSPECIFIED". |
| `network_config.pod_cidr_overprovision_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `network_config.pod_cidr_overprovision_config.disabled` | `"bool"` | required | See provider docs |
| `node_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_config.boot_disk_kms_key` | `"string"` | optional | The Customer Managed Encryption Key used to encrypt the boot disk attached to each node in the node pool. |
| `node_config.disk_size_gb` | `"number"` | optional, computed/defaultable | Size of the disk attached to each node, specified in GB. The smallest allowed disk size is 10GB. |
| `node_config.disk_type` | `"string"` | optional, computed/defaultable | Type of the disk attached to each node. Such as pd-standard, pd-balanced or pd-ssd |
| `node_config.effective_taints` | `["list",["object",{"effect":"string","key":"string","value":"string"}]]` | computed-only | List of kubernetes taints applied to each node. |
| `node_config.enable_confidential_storage` | `"bool"` | optional | If enabled boot disks are configured with confidential mode. |
| `node_config.flex_start` | `"bool"` | optional | Enables Flex Start provisioning model for the node pool |
| `node_config.image_type` | `"string"` | optional, computed/defaultable | The image type to use for this node. Note that for a given image type, the latest version of it will be used. |
| `node_config.labels` | `["map","string"]` | optional, computed/defaultable | The map of Kubernetes labels (key/value pairs) to be applied to each node. These will added in addition to any default label(s) that Kubernetes may apply to the node. |
| `node_config.local_ssd_count` | `"number"` | optional, computed/defaultable | The number of local SSD disks to be attached to the node. |
| `node_config.local_ssd_encryption_mode` | `"string"` | optional | LocalSsdEncryptionMode specified the method used for encrypting the local SSDs attached to the node. |
| `node_config.logging_variant` | `"string"` | optional, computed/defaultable | Type of logging agent that is used as the default value for node pools in the cluster. Valid values include DEFAULT and MAX_THROUGHPUT. |
| `node_config.machine_type` | `"string"` | optional, computed/defaultable | The name of a Google Compute Engine machine type. |
| `node_config.max_run_duration` | `"string"` | optional | The runtime of each node in the node pool in seconds, terminated by 's'. Example: "3600s". |
| `node_config.metadata` | `["map","string"]` | optional, computed/defaultable | The metadata key/value pairs assigned to instances in the cluster. |
| `node_config.min_cpu_platform` | `"string"` | optional, computed/defaultable | Minimum CPU platform to be used by this instance. The instance may be scheduled on the specified or newer CPU platform. |
| `node_config.node_group` | `"string"` | optional | Setting this field will assign instances of this pool to run on the specified node group. This is useful for running workloads on sole tenant nodes. |
| `node_config.oauth_scopes` | `["set","string"]` | optional, computed/defaultable | The set of Google API scopes to be made available on all of the node VMs. |
| `node_config.preemptible` | `"bool"` | optional | Whether the nodes are created as preemptible VM instances. |
| `node_config.resource_labels` | `["map","string"]` | optional | The GCE resource labels (a map of key/value pairs) to be applied to the node pool. |
| `node_config.resource_manager_tags` | `["map","string"]` | optional | A map of resource manager tags. Resource manager tag keys and values have the same definition as resource manager tags. Keys must be in the format tagKeys/{tag_key_id}, and values are in the format tagValues/456. The field is ignored (both PUT & PATCH) when empty. |
| `node_config.service_account` | `"string"` | optional, computed/defaultable | The Google Cloud Platform Service Account to be used by the node VMs. |
| `node_config.spot` | `"bool"` | optional | Whether the nodes are created as spot VM instances. |
| `node_config.storage_pools` | `["list","string"]` | optional | The list of Storage Pools where boot disks are provisioned. |
| `node_config.tags` | `["list","string"]` | optional | The list of instance tags applied to all nodes. |
| `node_config.advanced_machine_features` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_config.advanced_machine_features.enable_nested_virtualization` | `"bool"` | optional | Whether the node should have nested virtualization enabled. |
| `node_config.advanced_machine_features.performance_monitoring_unit` | `"string"` | optional | Level of Performance Monitoring Unit (PMU) requested. If unset, no access to the PMU is assumed. |
| `node_config.advanced_machine_features.threads_per_core` | `"number"` | required | The number of threads per physical core. To disable simultaneous multithreading (SMT) set this to 1. If unset, the maximum number of threads supported per core by the underlying processor is assumed. |
| `node_config.boot_disk` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_config.boot_disk.disk_type` | `"string"` | optional, computed/defaultable | Type of the disk attached to each node. Such as pd-standard, pd-balanced or pd-ssd |
| `node_config.boot_disk.provisioned_iops` | `"number"` | optional, computed/defaultable | Configured IOPs provisioning. Only valid with disk type hyperdisk-balanced. |
| `node_config.boot_disk.provisioned_throughput` | `"number"` | optional, computed/defaultable | Configured throughput provisioning. Only valid with disk type hyperdisk-balanced. |
| `node_config.boot_disk.size_gb` | `"number"` | optional, computed/defaultable | Size of the disk attached to each node, specified in GB. The smallest allowed disk size is 10GB. |
| `node_config.confidential_nodes` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_config.confidential_nodes.confidential_instance_type` | `"string"` | optional | Defines the type of technology used by the confidential node. |
| `node_config.confidential_nodes.enabled` | `"bool"` | required | Whether Confidential Nodes feature is enabled for all nodes in this pool. |
| `node_config.containerd_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_config.containerd_config.private_registry_access_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_config.containerd_config.private_registry_access_config.enabled` | `"bool"` | required | Whether or not private registries are configured. |
| `node_config.containerd_config.private_registry_access_config.certificate_authority_domain_config` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `node_config.containerd_config.private_registry_access_config.certificate_authority_domain_config.fqdns` | `["list","string"]` | required | List of fully-qualified-domain-names. IPv4s and port specification are supported. |
| `node_config.containerd_config.private_registry_access_config.certificate_authority_domain_config.gcp_secret_manager_certificate_config` | nested block | list; min=1; max=1 | Consult provider docs for interactions |
| `node_config.containerd_config.private_registry_access_config.certificate_authority_domain_config.gcp_secret_manager_certificate_config.secret_uri` | `"string"` | required | URI for the secret that hosts a certificate. Must be in the format 'projects/PROJECT_NUM/secrets/SECRET_NAME/versions/VERSION_OR_LATEST'. |
| `node_config.ephemeral_storage_local_ssd_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_config.ephemeral_storage_local_ssd_config.data_cache_count` | `"number"` | optional | Number of local SSDs to be utilized for GKE Data Cache. Uses NVMe interfaces. |
| `node_config.ephemeral_storage_local_ssd_config.local_ssd_count` | `"number"` | required | Number of local SSDs to use to back ephemeral storage. Uses NVMe interfaces. Each local SSD must be 375 or 3000 GB in size, and all local SSDs must share the same size. |
| `node_config.fast_socket` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_config.fast_socket.enabled` | `"bool"` | required | Whether or not NCCL Fast Socket is enabled |
| `node_config.gcfs_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_config.gcfs_config.enabled` | `"bool"` | required | Whether or not GCFS is enabled |
| `node_config.guest_accelerator` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `node_config.guest_accelerator.count` | `"number"` | required | The number of the accelerator cards exposed to an instance. |
| `node_config.guest_accelerator.gpu_partition_size` | `"string"` | optional | Size of partitions to create on the GPU. Valid values are described in the NVIDIA mig user guide (https://docs.nvidia.com/datacenter/tesla/mig-user-guide/#partitioning) |
| `node_config.guest_accelerator.type` | `"string"` | required | The accelerator type resource name. |
| `node_config.guest_accelerator.gpu_driver_installation_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_config.guest_accelerator.gpu_driver_installation_config.gpu_driver_version` | `"string"` | required | Mode for how the GPU driver is installed. |
| `node_config.guest_accelerator.gpu_sharing_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_config.guest_accelerator.gpu_sharing_config.gpu_sharing_strategy` | `"string"` | required | The type of GPU sharing strategy to enable on the GPU node. Possible values are described in the API package (https://pkg.go.dev/google.golang.org/api/container/v1#GPUSharingConfig) |
| `node_config.guest_accelerator.gpu_sharing_config.max_shared_clients_per_gpu` | `"number"` | required | The maximum number of containers that can share a GPU. |
| `node_config.gvnic` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_config.gvnic.enabled` | `"bool"` | required | Whether or not gvnic is enabled |
| `node_config.host_maintenance_policy` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_config.host_maintenance_policy.maintenance_interval` | `"string"` | required | . |
| `node_config.kubelet_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_config.kubelet_config.allowed_unsafe_sysctls` | `["list","string"]` | optional | Defines a comma-separated allowlist of unsafe sysctls or sysctl patterns which can be set on the Pods. |
| `node_config.kubelet_config.container_log_max_files` | `"number"` | optional | Defines the maximum number of container log files that can be present for a container. |
| `node_config.kubelet_config.container_log_max_size` | `"string"` | optional | Defines the maximum size of the container log file before it is rotated. |
| `node_config.kubelet_config.cpu_cfs_quota` | `"bool"` | optional, computed/defaultable | Enable CPU CFS quota enforcement for containers that specify CPU limits. |
| `node_config.kubelet_config.cpu_cfs_quota_period` | `"string"` | optional | Set the CPU CFS quota period value 'cpu.cfs_period_us'. |
| `node_config.kubelet_config.cpu_manager_policy` | `"string"` | optional | Control the CPU management policy on the node. |
| `node_config.kubelet_config.eviction_max_pod_grace_period_seconds` | `"number"` | optional | Defines the maximum allowed grace period (in seconds) to use when terminating pods in response to a soft eviction threshold being met. |
| `node_config.kubelet_config.image_gc_high_threshold_percent` | `"number"` | optional | Defines the percent of disk usage after which image garbage collection is always run. |
| `node_config.kubelet_config.image_gc_low_threshold_percent` | `"number"` | optional | Defines the percent of disk usage before which image garbage collection is never run. Lowest disk usage to garbage collect to. |
| `node_config.kubelet_config.image_maximum_gc_age` | `"string"` | optional | Defines the maximum age an image can be unused before it is garbage collected. |
| `node_config.kubelet_config.image_minimum_gc_age` | `"string"` | optional | Defines the minimum age for an unused image before it is garbage collected. |
| `node_config.kubelet_config.insecure_kubelet_readonly_port_enabled` | `"string"` | optional, computed/defaultable | Controls whether the kubelet read-only port is enabled. It is strongly recommended to set this to `FALSE`. Possible values: `TRUE`, `FALSE`. |
| `node_config.kubelet_config.max_parallel_image_pulls` | `"number"` | optional, computed/defaultable | Set the maximum number of image pulls in parallel. |
| `node_config.kubelet_config.pod_pids_limit` | `"number"` | optional | Controls the maximum number of processes allowed to run in a pod. |
| `node_config.kubelet_config.single_process_oom_kill` | `"bool"` | optional | Defines whether to enable single process OOM killer. |
| `node_config.kubelet_config.eviction_minimum_reclaim` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_config.kubelet_config.eviction_minimum_reclaim.imagefs_available` | `"string"` | optional | Defines percentage of minimum reclaim for imagefs.available. |
| `node_config.kubelet_config.eviction_minimum_reclaim.imagefs_inodes_free` | `"string"` | optional | Defines percentage of minimum reclaim for imagefs.inodesFree. |
| `node_config.kubelet_config.eviction_minimum_reclaim.memory_available` | `"string"` | optional | Defines percentage of minimum reclaim for memory.available. |
| `node_config.kubelet_config.eviction_minimum_reclaim.nodefs_available` | `"string"` | optional | Defines percentage of minimum reclaim for nodefs.available. |
| `node_config.kubelet_config.eviction_minimum_reclaim.nodefs_inodes_free` | `"string"` | optional | Defines percentage of minimum reclaim for nodefs.inodesFree. |
| `node_config.kubelet_config.eviction_minimum_reclaim.pid_available` | `"string"` | optional | Defines percentage of minimum reclaim for pid.available. |
| `node_config.kubelet_config.eviction_soft` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_config.kubelet_config.eviction_soft.imagefs_available` | `"string"` | optional | Defines percentage of soft eviction threshold for imagefs.available. |
| `node_config.kubelet_config.eviction_soft.imagefs_inodes_free` | `"string"` | optional | Defines percentage of soft eviction threshold for imagefs.inodesFree. |
| `node_config.kubelet_config.eviction_soft.memory_available` | `"string"` | optional | Defines quantity of soft eviction threshold for memory.available. |
| `node_config.kubelet_config.eviction_soft.nodefs_available` | `"string"` | optional | Defines percentage of soft eviction threshold for nodefs.available. |
| `node_config.kubelet_config.eviction_soft.nodefs_inodes_free` | `"string"` | optional | Defines percentage of soft eviction threshold for nodefs.inodesFree. |
| `node_config.kubelet_config.eviction_soft.pid_available` | `"string"` | optional | Defines percentage of soft eviction threshold for pid.available. |
| `node_config.kubelet_config.eviction_soft_grace_period` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_config.kubelet_config.eviction_soft_grace_period.imagefs_available` | `"string"` | optional | Defines grace period for the imagefs.available soft eviction threshold |
| `node_config.kubelet_config.eviction_soft_grace_period.imagefs_inodes_free` | `"string"` | optional | Defines grace period for the imagefs.inodesFree soft eviction threshold. |
| `node_config.kubelet_config.eviction_soft_grace_period.memory_available` | `"string"` | optional | Defines grace period for the memory.available soft eviction threshold. |
| `node_config.kubelet_config.eviction_soft_grace_period.nodefs_available` | `"string"` | optional | Defines grace period for the nodefs.available soft eviction threshold. |
| `node_config.kubelet_config.eviction_soft_grace_period.nodefs_inodes_free` | `"string"` | optional | Defines grace period for the nodefs.inodesFree soft eviction threshold. |
| `node_config.kubelet_config.eviction_soft_grace_period.pid_available` | `"string"` | optional | Defines grace period for the pid.available soft eviction threshold. |
| `node_config.kubelet_config.memory_manager` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_config.kubelet_config.memory_manager.policy` | `"string"` | optional, computed/defaultable | The Memory Manager policy to use. This policy guides how memory and hugepages are allocated and managed for pods on the node, influencing NUMA affinity. |
| `node_config.kubelet_config.topology_manager` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_config.kubelet_config.topology_manager.policy` | `"string"` | optional, computed/defaultable | The Topology Manager policy to use. This policy dictates how resource alignment is handled on the node. |
| `node_config.kubelet_config.topology_manager.scope` | `"string"` | optional, computed/defaultable | The Topology Manager scope, defining the granularity at which policy decisions are applied. Valid values are "container" (resources are aligned per container within a pod) or "pod" (resources are aligned for the entire pod). |
| `node_config.linux_node_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_config.linux_node_config.cgroup_mode` | `"string"` | optional, computed/defaultable | cgroupMode specifies the cgroup mode to be used on the node. |
| `node_config.linux_node_config.sysctls` | `["map","string"]` | optional | The Linux kernel parameters to be applied to the nodes and all pods running on the nodes. |
| `node_config.linux_node_config.transparent_hugepage_defrag` | `"string"` | optional | The Linux kernel transparent hugepage defrag setting. |
| `node_config.linux_node_config.transparent_hugepage_enabled` | `"string"` | optional, computed/defaultable | The Linux kernel transparent hugepage setting. |
| `node_config.linux_node_config.hugepages_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_config.linux_node_config.hugepages_config.hugepage_size_1g` | `"number"` | optional | Amount of 1G hugepages. |
| `node_config.linux_node_config.hugepages_config.hugepage_size_2m` | `"number"` | optional | Amount of 2M hugepages. |
| `node_config.local_nvme_ssd_block_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_config.local_nvme_ssd_block_config.local_ssd_count` | `"number"` | required | Number of raw-block local NVMe SSD disks to be attached to the node. Each local SSD is 375 GB in size. |
| `node_config.reservation_affinity` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_config.reservation_affinity.consume_reservation_type` | `"string"` | required | Corresponds to the type of reservation consumption. |
| `node_config.reservation_affinity.key` | `"string"` | optional | The label key of a reservation resource. |
| `node_config.reservation_affinity.values` | `["set","string"]` | optional | The label values of the reservation resource. |
| `node_config.secondary_boot_disks` | nested block | list; min=0; max=127 | Consult provider docs for interactions |
| `node_config.secondary_boot_disks.disk_image` | `"string"` | required | Disk image to create the secondary boot disk from |
| `node_config.secondary_boot_disks.mode` | `"string"` | optional | Mode for how the secondary boot disk is used. |
| `node_config.shielded_instance_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_config.shielded_instance_config.enable_integrity_monitoring` | `"bool"` | optional | Defines whether the instance has integrity monitoring enabled. |
| `node_config.shielded_instance_config.enable_secure_boot` | `"bool"` | optional | Defines whether the instance has Secure Boot enabled. |
| `node_config.sole_tenant_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_config.sole_tenant_config.min_node_cpus` | `"number"` | optional | Specifies the minimum number of vCPUs that each sole tenant node must have to use CPU overcommit. If not specified, the CPU overcommit feature is disabled. |
| `node_config.sole_tenant_config.node_affinity` | nested block | set; min=1; max=unspecified | Consult provider docs for interactions |
| `node_config.sole_tenant_config.node_affinity.key` | `"string"` | required | . |
| `node_config.sole_tenant_config.node_affinity.operator` | `"string"` | required | . |
| `node_config.sole_tenant_config.node_affinity.values` | `["list","string"]` | required | . |
| `node_config.taint` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `node_config.taint.effect` | `"string"` | required | Effect for taint. |
| `node_config.taint.key` | `"string"` | required | Key for taint. |
| `node_config.taint.value` | `"string"` | required | Value for taint. |
| `node_config.windows_node_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_config.windows_node_config.osversion` | `"string"` | optional | The OS Version of the windows nodepool.Values are OS_VERSION_UNSPECIFIED,OS_VERSION_LTSC2019 and OS_VERSION_LTSC2022 |
| `node_config.workload_metadata_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_config.workload_metadata_config.mode` | `"string"` | required | Mode is the configuration for how to expose metadata to workloads running on the node. |
| `placement_policy` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `placement_policy.policy_name` | `"string"` | optional | If set, refers to the name of a custom resource policy supplied by the user. The resource policy must be in the same project and region as the node pool. If not found, InvalidArgument error is returned. |
| `placement_policy.tpu_topology` | `"string"` | optional | The TPU topology like "2x4" or "2x2x2". https://cloud.google.com/kubernetes-engine/docs/concepts/plan-tpus#topology |
| `placement_policy.type` | `"string"` | required | Type defines the type of placement policy |
| `queued_provisioning` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `queued_provisioning.enabled` | `"bool"` | required | Whether nodes in this node pool are obtainable solely through the ProvisioningRequest API |
| `timeouts` | nested block | single; min=0; max=unspecified | Consult provider docs for interactions |
| `timeouts.create` | `"string"` | optional | See provider docs |
| `timeouts.delete` | `"string"` | optional | See provider docs |
| `timeouts.update` | `"string"` | optional | See provider docs |
| `upgrade_settings` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `upgrade_settings.max_surge` | `"number"` | optional, computed/defaultable | The number of additional nodes that can be added to the node pool during an upgrade. Increasing max_surge raises the number of nodes that can be upgraded simultaneously. Can be set to 0 or greater. |
| `upgrade_settings.max_unavailable` | `"number"` | optional, computed/defaultable | The number of nodes that can be simultaneously unavailable during an upgrade. Increasing max_unavailable raises the number of nodes that can be upgraded in parallel. Can be set to 0 or greater. |
| `upgrade_settings.strategy` | `"string"` | optional | Update strategy for the given nodepool. |
| `upgrade_settings.blue_green_settings` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `upgrade_settings.blue_green_settings.node_pool_soak_duration` | `"string"` | optional, computed/defaultable | Time needed after draining entire blue pool. After this period, blue pool will be cleaned up. |
| `upgrade_settings.blue_green_settings.standard_rollout_policy` | nested block | list; min=1; max=1 | Consult provider docs for interactions |
| `upgrade_settings.blue_green_settings.standard_rollout_policy.batch_node_count` | `"number"` | optional, computed/defaultable | Number of blue nodes to drain in a batch. |
| `upgrade_settings.blue_green_settings.standard_rollout_policy.batch_percentage` | `"number"` | optional, computed/defaultable | Percentage of the blue pool nodes to drain in a batch. |
| `upgrade_settings.blue_green_settings.standard_rollout_policy.batch_soak_duration` | `"string"` | optional, computed/defaultable | Soak time after each batch gets drained. |
