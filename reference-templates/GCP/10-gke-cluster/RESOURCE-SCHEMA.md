# google_container_cluster: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `allow_net_admin` | `"bool"` | optional | Enable NET_ADMIN for this cluster. |
| `cluster_ipv4_cidr` | `"string"` | optional, computed/defaultable | The IP address range of the Kubernetes pods in this cluster in CIDR notation (e.g. 10.96.0.0/14). Leave blank to have one automatically chosen or specify a /14 block in 10.0.0.0/8. This field will only work for routes-based clusters, where ip_allocation_policy is not defined. |
| `datapath_provider` | `"string"` | optional, computed/defaultable | The desired datapath provider for this cluster. By default, uses the IPTables-based kube-proxy implementation. |
| `default_max_pods_per_node` | `"number"` | optional, computed/defaultable | The default maximum number of pods per node in this cluster. This doesn't work on "routes-based" clusters, clusters that don't have IP Aliasing enabled. |
| `deletion_protection` | `"bool"` | optional | When the field is set to true or unset in Terraform state, a terraform apply or terraform destroy that would delete the cluster will fail. When the field is set to false, deleting the cluster is allowed. |
| `description` | `"string"` | optional | Description of the cluster. |
| `disable_l4_lb_firewall_reconciliation` | `"bool"` | optional | Disable L4 load balancer VPC firewalls to enable firewall policies. |
| `effective_labels` | `["map","string"]` | computed-only | All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Terraform, other clients and services. |
| `enable_autopilot` | `"bool"` | optional | Enable Autopilot for this cluster. |
| `enable_cilium_clusterwide_network_policy` | `"bool"` | optional | Whether Cilium cluster-wide network policy is enabled on this cluster. |
| `enable_fqdn_network_policy` | `"bool"` | optional | Whether FQDN Network Policy is enabled on this cluster. |
| `enable_intranode_visibility` | `"bool"` | optional, computed/defaultable | Whether Intra-node visibility is enabled for this cluster. This makes same node pod to pod traffic visible for VPC network. |
| `enable_kubernetes_alpha` | `"bool"` | optional | Whether to enable Kubernetes Alpha features for this cluster. Note that when this option is enabled, the cluster cannot be upgraded and will be automatically deleted after 30 days. |
| `enable_l4_ilb_subsetting` | `"bool"` | optional | Whether L4ILB Subsetting is enabled for this cluster. |
| `enable_legacy_abac` | `"bool"` | optional | Whether the ABAC authorizer is enabled for this cluster. When enabled, identities in the system, including service accounts, nodes, and controllers, will have statically granted permissions beyond those provided by the RBAC configuration or IAM. Defaults to false. |
| `enable_multi_networking` | `"bool"` | optional | Whether multi-networking is enabled for this cluster. |
| `enable_shielded_nodes` | `"bool"` | optional | Enable Shielded Nodes features on all nodes in this cluster. Defaults to true. |
| `enable_tpu` | `"bool"` | optional | Whether to enable Cloud TPU resources in this cluster. |
| `endpoint` | `"string"` | computed-only | The IP address of this cluster's Kubernetes master. |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `in_transit_encryption_config` | `"string"` | optional | Defines the config of in-transit encryption |
| `initial_node_count` | `"number"` | optional | The number of nodes to create in this cluster's default node pool. In regional or multi-zonal clusters, this is the number of nodes per zone. Must be set if node_pool is not set. If you're using google_container_node_pool objects with no default node pool, you'll need to set this to a value of at least 1, alongside setting remove_default_node_pool to true. |
| `label_fingerprint` | `"string"` | computed-only | The fingerprint of the set of labels for this cluster. |
| `location` | `"string"` | optional, computed/defaultable | The location (region or zone) in which the cluster master will be created, as well as the default node location. If you specify a zone (such as us-central1-a), the cluster will be a zonal cluster with a single cluster master. If you specify a region (such as us-west1), the cluster will be a regional cluster with multiple masters spread across zones in the region, and with default node locations in those zones as well. |
| `logging_service` | `"string"` | optional, computed/defaultable | The logging service that the cluster should write logs to. Available options include logging.googleapis.com(Legacy Stackdriver), logging.googleapis.com/kubernetes(Stackdriver Kubernetes Engine Logging), and none. Defaults to logging.googleapis.com/kubernetes. |
| `master_version` | `"string"` | computed-only | The current version of the master in the cluster. This may be different than the min_master_version set in the config if the master has been updated by GKE. |
| `min_master_version` | `"string"` | optional | The minimum version of the master. GKE will auto-update the master to new versions, so this does not guarantee the current master version--use the read-only master_version field to obtain that. If unset, the cluster's version will be set by GKE to the version of the most recent official release (which is not necessarily the latest version). |
| `monitoring_service` | `"string"` | optional, computed/defaultable | The monitoring service that the cluster should write metrics to. Automatically send metrics from pods in the cluster to the Google Cloud Monitoring API. VM metrics will be collected by Google Compute Engine regardless of this setting Available options include monitoring.googleapis.com(Legacy Stackdriver), monitoring.googleapis.com/kubernetes(Stackdriver Kubernetes Engine Monitoring), and none. Defaults to monitoring.googleapis.com/kubernetes. |
| `name` | `"string"` | required | The name of the cluster, unique within the project and location. |
| `network` | `"string"` | optional | The name or self_link of the Google Compute Engine network to which the cluster is connected. For Shared VPC, set this to the self link of the shared network. |
| `networking_mode` | `"string"` | optional, computed/defaultable | Determines whether alias IPs or routes will be used for pod IPs in the cluster. Defaults to VPC_NATIVE for new clusters. |
| `node_locations` | `["set","string"]` | optional, computed/defaultable | The list of zones in which the cluster's nodes are located. Nodes must be in the region of their regional cluster or in the same region as their cluster's zone for zonal clusters. If this is specified for a zonal cluster, omit the cluster's zone. |
| `node_version` | `"string"` | optional, computed/defaultable | The Kubernetes version on the nodes. Must either be unset or set to the same value as min_master_version on create. Defaults to the default version set by GKE which is not necessarily the latest version. This only affects nodes in the default node pool. While a fuzzy version can be specified, it's recommended that you specify explicit versions as Terraform will see spurious diffs when fuzzy versions are used. See the google_container_engine_versions data source's version_prefix field to approximate fuzzy versions in a Terraform-compatible way. To update nodes in other node pools, use the version attribute on the node pool. |
| `operation` | `"string"` | computed-only | See provider docs |
| `private_ipv6_google_access` | `"string"` | optional, computed/defaultable | The desired state of IPv6 connectivity to Google Services. By default, no private IPv6 access to or from Google Services (all access will be via IPv4). |
| `project` | `"string"` | optional, computed/defaultable | The ID of the project in which the resource belongs. If it is not provided, the provider project is used. |
| `remove_default_node_pool` | `"bool"` | optional | If true, deletes the default node pool upon cluster creation. If you're using google_container_node_pool resources with no default node pool, this should be set to true, alongside setting initial_node_count to at least 1. |
| `resource_labels` | `["map","string"]` | optional | The GCE resource labels (a map of key/value pairs) to be applied to the cluster. **Note**: This field is non-authoritative, and will only manage the labels present in your configuration. Please refer to the field 'effective_labels' for all of the labels present on the resource. |
| `self_link` | `"string"` | computed-only | Server-defined URL for the resource. |
| `services_ipv4_cidr` | `"string"` | computed-only | The IP address range of the Kubernetes services in this cluster, in CIDR notation (e.g. 1.2.3.4/29). Service addresses are typically put in the last /16 from the container CIDR. |
| `subnetwork` | `"string"` | optional, computed/defaultable | The name or self_link of the Google Compute Engine subnetwork in which the cluster's instances are launched. |
| `terraform_labels` | `["map","string"]` | computed-only | The combination of labels configured directly on the resource and default labels configured on the provider. |
| `tpu_ipv4_cidr_block` | `"string"` | computed-only | The IP address range of the Cloud TPUs in this cluster, in CIDR notation (e.g. 1.2.3.4/29). |
| `addons_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `addons_config.cloudrun_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `addons_config.cloudrun_config.disabled` | `"bool"` | required | See provider docs |
| `addons_config.cloudrun_config.load_balancer_type` | `"string"` | optional | See provider docs |
| `addons_config.config_connector_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `addons_config.config_connector_config.enabled` | `"bool"` | required | See provider docs |
| `addons_config.dns_cache_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `addons_config.dns_cache_config.enabled` | `"bool"` | required | See provider docs |
| `addons_config.gce_persistent_disk_csi_driver_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `addons_config.gce_persistent_disk_csi_driver_config.enabled` | `"bool"` | required | See provider docs |
| `addons_config.gcp_filestore_csi_driver_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `addons_config.gcp_filestore_csi_driver_config.enabled` | `"bool"` | required | See provider docs |
| `addons_config.gcs_fuse_csi_driver_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `addons_config.gcs_fuse_csi_driver_config.enabled` | `"bool"` | required | See provider docs |
| `addons_config.gke_backup_agent_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `addons_config.gke_backup_agent_config.enabled` | `"bool"` | required | See provider docs |
| `addons_config.horizontal_pod_autoscaling` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `addons_config.horizontal_pod_autoscaling.disabled` | `"bool"` | required | See provider docs |
| `addons_config.http_load_balancing` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `addons_config.http_load_balancing.disabled` | `"bool"` | required | See provider docs |
| `addons_config.lustre_csi_driver_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `addons_config.lustre_csi_driver_config.enable_legacy_lustre_port` | `"bool"` | optional | If set to true, the Lustre CSI driver will initialize LNet (the virtual network layer for Lustre kernel module) using port 6988. This flag is required to workaround a port conflict with the gke-metadata-server on GKE nodes. |
| `addons_config.lustre_csi_driver_config.enabled` | `"bool"` | required | Whether the Lustre CSI driver is enabled for this cluster. |
| `addons_config.network_policy_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `addons_config.network_policy_config.disabled` | `"bool"` | required | See provider docs |
| `addons_config.parallelstore_csi_driver_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `addons_config.parallelstore_csi_driver_config.enabled` | `"bool"` | required | See provider docs |
| `addons_config.ray_operator_config` | nested block | list; min=0; max=3 | Consult provider docs for interactions |
| `addons_config.ray_operator_config.enabled` | `"bool"` | required | See provider docs |
| `addons_config.ray_operator_config.ray_cluster_logging_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `addons_config.ray_operator_config.ray_cluster_logging_config.enabled` | `"bool"` | required | See provider docs |
| `addons_config.ray_operator_config.ray_cluster_monitoring_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `addons_config.ray_operator_config.ray_cluster_monitoring_config.enabled` | `"bool"` | required | See provider docs |
| `addons_config.stateful_ha_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `addons_config.stateful_ha_config.enabled` | `"bool"` | required | See provider docs |
| `anonymous_authentication_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `anonymous_authentication_config.mode` | `"string"` | required | Setting this to LIMITED will restrict authentication of anonymous users to health check endpoints only. Accepted values are: * ENABLED: Authentication of anonymous users is enabled for all endpoints. * LIMITED: Anonymous access is only allowed for health check endpoints. |
| `authenticator_groups_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `authenticator_groups_config.security_group` | `"string"` | required | The name of the RBAC security group for use with Google security groups in Kubernetes RBAC. Group name must be in format gke-security-groups@yourdomain.com. |
| `binary_authorization` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `binary_authorization.enabled` | `"bool"` | optional, deprecated | Enable Binary Authorization for this cluster. |
| `binary_authorization.evaluation_mode` | `"string"` | optional, computed/defaultable | Mode of operation for Binary Authorization policy evaluation. |
| `cluster_autoscaling` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `cluster_autoscaling.auto_provisioning_locations` | `["list","string"]` | optional, computed/defaultable | The list of Google Compute Engine zones in which the NodePool's nodes can be created by NAP. |
| `cluster_autoscaling.autoscaling_profile` | `"string"` | optional | Configuration options for the Autoscaling profile feature, which lets you choose whether the cluster autoscaler should optimize for resource utilization or resource availability when deciding to remove nodes from a cluster. Can be BALANCED or OPTIMIZE_UTILIZATION. Defaults to BALANCED. |
| `cluster_autoscaling.default_compute_class_enabled` | `"bool"` | optional | Specifies whether default compute class behaviour is enabled. If enabled, cluster autoscaler will use Compute Class with name default for all the workloads, if not overriden. |
| `cluster_autoscaling.enabled` | `"bool"` | optional, computed/defaultable | Whether node auto-provisioning is enabled. Resource limits for cpu and memory must be defined to enable node auto-provisioning. |
| `cluster_autoscaling.auto_provisioning_defaults` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `cluster_autoscaling.auto_provisioning_defaults.boot_disk_kms_key` | `"string"` | optional | The Customer Managed Encryption Key used to encrypt the boot disk attached to each node in the node pool. |
| `cluster_autoscaling.auto_provisioning_defaults.disk_size` | `"number"` | optional | Size of the disk attached to each node, specified in GB. The smallest allowed disk size is 10GB. |
| `cluster_autoscaling.auto_provisioning_defaults.disk_type` | `"string"` | optional | Type of the disk attached to each node. |
| `cluster_autoscaling.auto_provisioning_defaults.image_type` | `"string"` | optional | The default image type used by NAP once a new node pool is being created. |
| `cluster_autoscaling.auto_provisioning_defaults.min_cpu_platform` | `"string"` | optional | Minimum CPU platform to be used by this instance. The instance may be scheduled on the specified or newer CPU platform. Applicable values are the friendly names of CPU platforms, such as Intel Haswell. |
| `cluster_autoscaling.auto_provisioning_defaults.oauth_scopes` | `["list","string"]` | optional, computed/defaultable | Scopes that are used by NAP when creating node pools. |
| `cluster_autoscaling.auto_provisioning_defaults.service_account` | `"string"` | optional | The Google Cloud Platform Service Account to be used by the node VMs. |
| `cluster_autoscaling.auto_provisioning_defaults.management` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `cluster_autoscaling.auto_provisioning_defaults.management.auto_repair` | `"bool"` | optional, computed/defaultable | Specifies whether the node auto-repair is enabled for the node pool. If enabled, the nodes in this node pool will be monitored and, if they fail health checks too many times, an automatic repair action will be triggered. |
| `cluster_autoscaling.auto_provisioning_defaults.management.auto_upgrade` | `"bool"` | optional, computed/defaultable | Specifies whether node auto-upgrade is enabled for the node pool. If enabled, node auto-upgrade helps keep the nodes in your node pool up to date with the latest release version of Kubernetes. |
| `cluster_autoscaling.auto_provisioning_defaults.management.upgrade_options` | `["list",["object",{"auto_upgrade_start_time":"string","description":"string"}]]` | computed-only | Specifies the Auto Upgrade knobs for the node pool. |
| `cluster_autoscaling.auto_provisioning_defaults.shielded_instance_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `cluster_autoscaling.auto_provisioning_defaults.shielded_instance_config.enable_integrity_monitoring` | `"bool"` | optional | Defines whether the instance has integrity monitoring enabled. |
| `cluster_autoscaling.auto_provisioning_defaults.shielded_instance_config.enable_secure_boot` | `"bool"` | optional | Defines whether the instance has Secure Boot enabled. |
| `cluster_autoscaling.auto_provisioning_defaults.upgrade_settings` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `cluster_autoscaling.auto_provisioning_defaults.upgrade_settings.max_surge` | `"number"` | optional | The maximum number of nodes that can be created beyond the current size of the node pool during the upgrade process. |
| `cluster_autoscaling.auto_provisioning_defaults.upgrade_settings.max_unavailable` | `"number"` | optional | The maximum number of nodes that can be simultaneously unavailable during the upgrade process. |
| `cluster_autoscaling.auto_provisioning_defaults.upgrade_settings.strategy` | `"string"` | optional, computed/defaultable | Update strategy of the node pool. |
| `cluster_autoscaling.auto_provisioning_defaults.upgrade_settings.blue_green_settings` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `cluster_autoscaling.auto_provisioning_defaults.upgrade_settings.blue_green_settings.node_pool_soak_duration` | `"string"` | optional, computed/defaultable | Time needed after draining entire blue pool. After this period, blue pool will be cleaned up. A duration in seconds with up to nine fractional digits, ending with 's'. Example: "3.5s". |
| `cluster_autoscaling.auto_provisioning_defaults.upgrade_settings.blue_green_settings.standard_rollout_policy` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `cluster_autoscaling.auto_provisioning_defaults.upgrade_settings.blue_green_settings.standard_rollout_policy.batch_node_count` | `"number"` | optional, computed/defaultable | Number of blue nodes to drain in a batch. |
| `cluster_autoscaling.auto_provisioning_defaults.upgrade_settings.blue_green_settings.standard_rollout_policy.batch_percentage` | `"number"` | optional, computed/defaultable | Percentage of the bool pool nodes to drain in a batch. The range of this field should be (0.0, 1.0]. |
| `cluster_autoscaling.auto_provisioning_defaults.upgrade_settings.blue_green_settings.standard_rollout_policy.batch_soak_duration` | `"string"` | optional | Soak time after each batch gets drained. A duration in seconds with up to nine fractional digits, ending with 's'. Example: "3.5s". |
| `cluster_autoscaling.resource_limits` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `cluster_autoscaling.resource_limits.maximum` | `"number"` | required | Maximum amount of the resource in the cluster. |
| `cluster_autoscaling.resource_limits.minimum` | `"number"` | optional | Minimum amount of the resource in the cluster. |
| `cluster_autoscaling.resource_limits.resource_type` | `"string"` | required | The type of the resource. For example, cpu and memory. See the guide to using Node Auto-Provisioning for a list of types. |
| `confidential_nodes` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `confidential_nodes.confidential_instance_type` | `"string"` | optional | Defines the type of technology used by the confidential node. |
| `confidential_nodes.enabled` | `"bool"` | required | Whether Confidential Nodes feature is enabled for all nodes in this cluster. |
| `control_plane_endpoints_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `control_plane_endpoints_config.dns_endpoint_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `control_plane_endpoints_config.dns_endpoint_config.allow_external_traffic` | `"bool"` | optional | Controls whether user traffic is allowed over this endpoint. Note that GCP-managed services may still use the endpoint even if this is false. |
| `control_plane_endpoints_config.dns_endpoint_config.enable_k8s_certs_via_dns` | `"bool"` | optional | Controls whether the k8s certs auth is allowed via dns. |
| `control_plane_endpoints_config.dns_endpoint_config.enable_k8s_tokens_via_dns` | `"bool"` | optional | Controls whether the k8s token auth is allowed via dns. |
| `control_plane_endpoints_config.dns_endpoint_config.endpoint` | `"string"` | optional, computed/defaultable | The cluster's DNS endpoint. |
| `control_plane_endpoints_config.ip_endpoints_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `control_plane_endpoints_config.ip_endpoints_config.enabled` | `"bool"` | optional | Controls whether to allow direct IP access. |
| `cost_management_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `cost_management_config.enabled` | `"bool"` | required | Whether to enable GKE cost allocation. When you enable GKE cost allocation, the cluster name and namespace of your GKE workloads appear in the labels field of the billing export to BigQuery. Defaults to false. |
| `database_encryption` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `database_encryption.key_name` | `"string"` | optional | The key to use to encrypt/decrypt secrets. |
| `database_encryption.state` | `"string"` | required | ENCRYPTED or DECRYPTED. |
| `default_snat_status` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `default_snat_status.disabled` | `"bool"` | required | When disabled is set to false, default IP masquerade rules will be applied to the nodes to prevent sNAT on cluster internal traffic. |
| `dns_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `dns_config.additive_vpc_scope_dns_domain` | `"string"` | optional | Enable additive VPC scope DNS in a GKE cluster. |
| `dns_config.cluster_dns` | `"string"` | optional | Which in-cluster DNS provider should be used. |
| `dns_config.cluster_dns_domain` | `"string"` | optional | The suffix used for all cluster service records. |
| `dns_config.cluster_dns_scope` | `"string"` | optional | The scope of access to cluster DNS records. |
| `enable_k8s_beta_apis` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `enable_k8s_beta_apis.enabled_apis` | `["set","string"]` | required | Enabled Kubernetes Beta APIs. |
| `enterprise_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `enterprise_config.cluster_tier` | `"string"` | computed-only, deprecated | Indicates the effective cluster tier. Available options include STANDARD and ENTERPRISE. |
| `enterprise_config.desired_tier` | `"string"` | optional, computed/defaultable, deprecated | Indicates the desired cluster tier. Available options include STANDARD and ENTERPRISE. |
| `fleet` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `fleet.membership` | `"string"` | computed-only | Full resource name of the registered fleet membership of the cluster. |
| `fleet.membership_id` | `"string"` | computed-only | Short name of the fleet membership, for example "member-1". |
| `fleet.membership_location` | `"string"` | computed-only | Location of the fleet membership, for example "us-central1". |
| `fleet.membership_type` | `"string"` | optional | The type of the cluster's fleet membership. |
| `fleet.pre_registered` | `"bool"` | computed-only | Whether the cluster has been registered via the fleet API. |
| `fleet.project` | `"string"` | optional | The Fleet host project of the cluster. |
| `gateway_api_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `gateway_api_config.channel` | `"string"` | required | The Gateway API release channel to use for Gateway API. |
| `gke_auto_upgrade_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `gke_auto_upgrade_config.patch_mode` | `"string"` | required | The selected auto-upgrade patch type. Accepted values are: * ACCELERATED: Upgrades to the latest available patch version in a given minor and release channel. |
| `identity_service_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `identity_service_config.enabled` | `"bool"` | optional | Whether to enable the Identity Service component. |
| `ip_allocation_policy` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `ip_allocation_policy.cluster_ipv4_cidr_block` | `"string"` | optional, computed/defaultable | The IP address range for the cluster pod IPs. Set to blank to have a range chosen with the default size. Set to /netmask (e.g. /14) to have a range chosen with a specific netmask. Set to a CIDR notation (e.g. 10.96.0.0/14) from the RFC-1918 private networks (e.g. 10.0.0.0/8, 172.16.0.0/12, 192.168.0.0/16) to pick a specific range to use. |
| `ip_allocation_policy.cluster_secondary_range_name` | `"string"` | optional, computed/defaultable | The name of the existing secondary range in the cluster's subnetwork to use for pod IP addresses. Alternatively, cluster_ipv4_cidr_block can be used to automatically create a GKE-managed one. |
| `ip_allocation_policy.services_ipv4_cidr_block` | `"string"` | optional, computed/defaultable | The IP address range of the services IPs in this cluster. Set to blank to have a range chosen with the default size. Set to /netmask (e.g. /14) to have a range chosen with a specific netmask. Set to a CIDR notation (e.g. 10.96.0.0/14) from the RFC-1918 private networks (e.g. 10.0.0.0/8, 172.16.0.0/12, 192.168.0.0/16) to pick a specific range to use. |
| `ip_allocation_policy.services_secondary_range_name` | `"string"` | optional, computed/defaultable | The name of the existing secondary range in the cluster's subnetwork to use for service ClusterIPs. Alternatively, services_ipv4_cidr_block can be used to automatically create a GKE-managed one. |
| `ip_allocation_policy.stack_type` | `"string"` | optional | The IP Stack type of the cluster. Choose between IPV4 and IPV4_IPV6. Default type is IPV4 Only if not set |
| `ip_allocation_policy.additional_ip_ranges_config` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `ip_allocation_policy.additional_ip_ranges_config.pod_ipv4_range_names` | `["list","string"]` | optional | List of secondary ranges names within this subnetwork that can be used for pod IPs. |
| `ip_allocation_policy.additional_ip_ranges_config.subnetwork` | `"string"` | required | Name of the subnetwork. This can be the full path of the subnetwork or just the name. |
| `ip_allocation_policy.additional_pod_ranges_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `ip_allocation_policy.additional_pod_ranges_config.pod_range_names` | `["set","string"]` | required | Name for pod secondary ipv4 range which has the actual range defined ahead. |
| `ip_allocation_policy.auto_ipam_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `ip_allocation_policy.auto_ipam_config.enabled` | `"bool"` | required | The flag that enables Auto IPAM on this cluster. |
| `ip_allocation_policy.pod_cidr_overprovision_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `ip_allocation_policy.pod_cidr_overprovision_config.disabled` | `"bool"` | required | See provider docs |
| `logging_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `logging_config.enable_components` | `["list","string"]` | required | GKE components exposing logs. Valid values include SYSTEM_COMPONENTS, APISERVER, CONTROLLER_MANAGER, KCP_CONNECTION, KCP_SSHD, KCP_HPA, SCHEDULER, and WORKLOADS. |
| `maintenance_policy` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `maintenance_policy.daily_maintenance_window` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `maintenance_policy.daily_maintenance_window.duration` | `"string"` | computed-only | See provider docs |
| `maintenance_policy.daily_maintenance_window.start_time` | `"string"` | required | See provider docs |
| `maintenance_policy.maintenance_exclusion` | nested block | set; min=0; max=20 | Consult provider docs for interactions |
| `maintenance_policy.maintenance_exclusion.end_time` | `"string"` | required | See provider docs |
| `maintenance_policy.maintenance_exclusion.exclusion_name` | `"string"` | required | See provider docs |
| `maintenance_policy.maintenance_exclusion.start_time` | `"string"` | required | See provider docs |
| `maintenance_policy.maintenance_exclusion.exclusion_options` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `maintenance_policy.maintenance_exclusion.exclusion_options.scope` | `"string"` | required | The scope of automatic upgrades to restrict in the exclusion window. |
| `maintenance_policy.recurring_window` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `maintenance_policy.recurring_window.end_time` | `"string"` | required | See provider docs |
| `maintenance_policy.recurring_window.recurrence` | `"string"` | required | See provider docs |
| `maintenance_policy.recurring_window.start_time` | `"string"` | required | See provider docs |
| `master_auth` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `master_auth.client_certificate` | `"string"` | computed-only | Base64 encoded public certificate used by clients to authenticate to the cluster endpoint. |
| `master_auth.client_key` | `"string"` | computed-only, sensitive | Base64 encoded private key used by clients to authenticate to the cluster endpoint. |
| `master_auth.cluster_ca_certificate` | `"string"` | computed-only | Base64 encoded public certificate that is the root of trust for the cluster. |
| `master_auth.client_certificate_config` | nested block | list; min=1; max=1 | Consult provider docs for interactions |
| `master_auth.client_certificate_config.issue_client_certificate` | `"bool"` | required | Whether client certificate authorization is enabled for this cluster. |
| `master_authorized_networks_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `master_authorized_networks_config.gcp_public_cidrs_access_enabled` | `"bool"` | optional, computed/defaultable | Whether Kubernetes master is accessible via Google Compute Engine Public IPs. |
| `master_authorized_networks_config.private_endpoint_enforcement_enabled` | `"bool"` | optional, computed/defaultable | Whether authorized networks is enforced on the private endpoint or not. Defaults to false. |
| `master_authorized_networks_config.cidr_blocks` | nested block | set; min=0; max=unspecified | Consult provider docs for interactions |
| `master_authorized_networks_config.cidr_blocks.cidr_block` | `"string"` | required | External network that can access Kubernetes master through HTTPS. Must be specified in CIDR notation. |
| `master_authorized_networks_config.cidr_blocks.display_name` | `"string"` | optional | Field for users to identify CIDR blocks. |
| `mesh_certificates` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `mesh_certificates.enable_certificates` | `"bool"` | required | When enabled the GKE Workload Identity Certificates controller and node agent will be deployed in the cluster. |
| `monitoring_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `monitoring_config.enable_components` | `["list","string"]` | optional, computed/defaultable | GKE components exposing metrics. Valid values include SYSTEM_COMPONENTS, APISERVER, SCHEDULER, CONTROLLER_MANAGER, STORAGE, HPA, POD, DAEMONSET, DEPLOYMENT, STATEFULSET, KUBELET, CADVISOR, DCGM and JOBSET. |
| `monitoring_config.advanced_datapath_observability_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `monitoring_config.advanced_datapath_observability_config.enable_metrics` | `"bool"` | required | Whether or not the advanced datapath metrics are enabled. |
| `monitoring_config.advanced_datapath_observability_config.enable_relay` | `"bool"` | required | Whether or not Relay is enabled. |
| `monitoring_config.managed_prometheus` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `monitoring_config.managed_prometheus.enabled` | `"bool"` | required | Whether or not the managed collection is enabled. |
| `monitoring_config.managed_prometheus.auto_monitoring_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `monitoring_config.managed_prometheus.auto_monitoring_config.scope` | `"string"` | required | The scope of auto-monitoring. |
| `network_performance_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `network_performance_config.total_egress_bandwidth_tier` | `"string"` | required | Specifies the total network bandwidth tier for NodePools in the cluster. |
| `network_policy` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `network_policy.enabled` | `"bool"` | required | Whether network policy is enabled on the cluster. |
| `network_policy.provider` | `"string"` | optional | The selected network policy provider. |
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
| `node_pool` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `node_pool.initial_node_count` | `"number"` | optional, computed/defaultable | The initial number of nodes for the pool. In regional or multi-zonal clusters, this is the number of nodes per zone. Changing this will force recreation of the resource. |
| `node_pool.instance_group_urls` | `["list","string"]` | computed-only | The resource URLs of the managed instance groups associated with this node pool. |
| `node_pool.managed_instance_group_urls` | `["list","string"]` | computed-only | List of instance group URLs which have been assigned to this node pool. |
| `node_pool.max_pods_per_node` | `"number"` | optional, computed/defaultable | The maximum number of pods per node in this node pool. Note that this does not work on node pools which are "route-based" - that is, node pools belonging to clusters that do not have IP Aliasing enabled. |
| `node_pool.name` | `"string"` | optional, computed/defaultable | The name of the node pool. If left blank, Terraform will auto-generate a unique name. |
| `node_pool.name_prefix` | `"string"` | optional, computed/defaultable | Creates a unique name for the node pool beginning with the specified prefix. Conflicts with name. |
| `node_pool.node_count` | `"number"` | optional, computed/defaultable | The number of nodes per instance group. This field can be used to update the number of nodes per instance group but should not be used alongside autoscaling. |
| `node_pool.node_locations` | `["set","string"]` | optional, computed/defaultable | The list of zones in which the node pool's nodes should be located. Nodes must be in the region of their regional cluster or in the same region as their cluster's zone for zonal clusters. If unspecified, the cluster-level node_locations will be used. |
| `node_pool.version` | `"string"` | optional, computed/defaultable | The Kubernetes version for the nodes in this pool. Note that if this field and auto_upgrade are both specified, they will fight each other for what the node version should be, so setting both is highly discouraged. While a fuzzy version can be specified, it's recommended that you specify explicit versions as Terraform will see spurious diffs when fuzzy versions are used. See the google_container_engine_versions data source's version_prefix field to approximate fuzzy versions in a Terraform-compatible way. |
| `node_pool.autoscaling` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_pool.autoscaling.location_policy` | `"string"` | optional, computed/defaultable | Location policy specifies the algorithm used when scaling-up the node pool. "BALANCED" - Is a best effort policy that aims to balance the sizes of available zones. "ANY" - Instructs the cluster autoscaler to prioritize utilization of unused reservations, and reduces preemption risk for Spot VMs. |
| `node_pool.autoscaling.max_node_count` | `"number"` | optional | Maximum number of nodes per zone in the node pool. Must be >= min_node_count. Cannot be used with total limits. |
| `node_pool.autoscaling.min_node_count` | `"number"` | optional | Minimum number of nodes per zone in the node pool. Must be >=0 and <= max_node_count. Cannot be used with total limits. |
| `node_pool.autoscaling.total_max_node_count` | `"number"` | optional | Maximum number of all nodes in the node pool. Must be >= total_min_node_count. Cannot be used with per zone limits. |
| `node_pool.autoscaling.total_min_node_count` | `"number"` | optional | Minimum number of all nodes in the node pool. Must be >=0 and <= total_max_node_count. Cannot be used with per zone limits. |
| `node_pool.management` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_pool.management.auto_repair` | `"bool"` | optional | Whether the nodes will be automatically repaired. Enabled by default. |
| `node_pool.management.auto_upgrade` | `"bool"` | optional | Whether the nodes will be automatically upgraded. Enabled by default. |
| `node_pool.network_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_pool.network_config.create_pod_range` | `"bool"` | optional | Whether to create a new range for pod IPs in this node pool. Defaults are provided for pod_range and pod_ipv4_cidr_block if they are not specified. |
| `node_pool.network_config.enable_private_nodes` | `"bool"` | optional, computed/defaultable | Whether nodes have internal IP addresses only. |
| `node_pool.network_config.pod_ipv4_cidr_block` | `"string"` | optional, computed/defaultable | The IP address range for pod IPs in this node pool. Only applicable if create_pod_range is true. Set to blank to have a range chosen with the default size. Set to /netmask (e.g. /14) to have a range chosen with a specific netmask. Set to a CIDR notation (e.g. 10.96.0.0/14) to pick a specific range to use. |
| `node_pool.network_config.pod_range` | `"string"` | optional, computed/defaultable | The ID of the secondary range for pod IPs. If create_pod_range is true, this ID is used for the new range. If create_pod_range is false, uses an existing secondary range with this ID. |
| `node_pool.network_config.subnetwork` | `"string"` | computed-only | The subnetwork path for the node pool. Format: projects/{project}/regions/{region}/subnetworks/{subnetwork} . If the cluster is associated with multiple subnetworks, the subnetwork for the node pool is picked based on the IP utilization during node pool creation and is immutable. |
| `node_pool.network_config.additional_node_network_configs` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `node_pool.network_config.additional_node_network_configs.network` | `"string"` | optional | Name of the VPC where the additional interface belongs. |
| `node_pool.network_config.additional_node_network_configs.subnetwork` | `"string"` | optional | Name of the subnetwork where the additional interface belongs. |
| `node_pool.network_config.additional_pod_network_configs` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `node_pool.network_config.additional_pod_network_configs.max_pods_per_node` | `"number"` | optional, computed/defaultable | The maximum number of pods per node which use this pod network. |
| `node_pool.network_config.additional_pod_network_configs.secondary_pod_range` | `"string"` | optional | The name of the secondary range on the subnet which provides IP address for this pod range. |
| `node_pool.network_config.additional_pod_network_configs.subnetwork` | `"string"` | optional | Name of the subnetwork where the additional pod network belongs. |
| `node_pool.network_config.network_performance_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_pool.network_config.network_performance_config.total_egress_bandwidth_tier` | `"string"` | required | Specifies the total network bandwidth tier for the NodePool. [Valid values](https://cloud.google.com/kubernetes-engine/docs/reference/rest/v1/projects.locations.clusters.nodePools#NodePool.Tier) include: "TIER_1" and "TIER_UNSPECIFIED". |
| `node_pool.network_config.pod_cidr_overprovision_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_pool.network_config.pod_cidr_overprovision_config.disabled` | `"bool"` | required | See provider docs |
| `node_pool.node_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_pool.node_config.boot_disk_kms_key` | `"string"` | optional | The Customer Managed Encryption Key used to encrypt the boot disk attached to each node in the node pool. |
| `node_pool.node_config.disk_size_gb` | `"number"` | optional, computed/defaultable | Size of the disk attached to each node, specified in GB. The smallest allowed disk size is 10GB. |
| `node_pool.node_config.disk_type` | `"string"` | optional, computed/defaultable | Type of the disk attached to each node. Such as pd-standard, pd-balanced or pd-ssd |
| `node_pool.node_config.effective_taints` | `["list",["object",{"effect":"string","key":"string","value":"string"}]]` | computed-only | List of kubernetes taints applied to each node. |
| `node_pool.node_config.enable_confidential_storage` | `"bool"` | optional | If enabled boot disks are configured with confidential mode. |
| `node_pool.node_config.flex_start` | `"bool"` | optional | Enables Flex Start provisioning model for the node pool |
| `node_pool.node_config.image_type` | `"string"` | optional, computed/defaultable | The image type to use for this node. Note that for a given image type, the latest version of it will be used. |
| `node_pool.node_config.labels` | `["map","string"]` | optional, computed/defaultable | The map of Kubernetes labels (key/value pairs) to be applied to each node. These will added in addition to any default label(s) that Kubernetes may apply to the node. |
| `node_pool.node_config.local_ssd_count` | `"number"` | optional, computed/defaultable | The number of local SSD disks to be attached to the node. |
| `node_pool.node_config.local_ssd_encryption_mode` | `"string"` | optional | LocalSsdEncryptionMode specified the method used for encrypting the local SSDs attached to the node. |
| `node_pool.node_config.logging_variant` | `"string"` | optional, computed/defaultable | Type of logging agent that is used as the default value for node pools in the cluster. Valid values include DEFAULT and MAX_THROUGHPUT. |
| `node_pool.node_config.machine_type` | `"string"` | optional, computed/defaultable | The name of a Google Compute Engine machine type. |
| `node_pool.node_config.max_run_duration` | `"string"` | optional | The runtime of each node in the node pool in seconds, terminated by 's'. Example: "3600s". |
| `node_pool.node_config.metadata` | `["map","string"]` | optional, computed/defaultable | The metadata key/value pairs assigned to instances in the cluster. |
| `node_pool.node_config.min_cpu_platform` | `"string"` | optional, computed/defaultable | Minimum CPU platform to be used by this instance. The instance may be scheduled on the specified or newer CPU platform. |
| `node_pool.node_config.node_group` | `"string"` | optional | Setting this field will assign instances of this pool to run on the specified node group. This is useful for running workloads on sole tenant nodes. |
| `node_pool.node_config.oauth_scopes` | `["set","string"]` | optional, computed/defaultable | The set of Google API scopes to be made available on all of the node VMs. |
| `node_pool.node_config.preemptible` | `"bool"` | optional | Whether the nodes are created as preemptible VM instances. |
| `node_pool.node_config.resource_labels` | `["map","string"]` | optional | The GCE resource labels (a map of key/value pairs) to be applied to the node pool. |
| `node_pool.node_config.resource_manager_tags` | `["map","string"]` | optional | A map of resource manager tags. Resource manager tag keys and values have the same definition as resource manager tags. Keys must be in the format tagKeys/{tag_key_id}, and values are in the format tagValues/456. The field is ignored (both PUT & PATCH) when empty. |
| `node_pool.node_config.service_account` | `"string"` | optional, computed/defaultable | The Google Cloud Platform Service Account to be used by the node VMs. |
| `node_pool.node_config.spot` | `"bool"` | optional | Whether the nodes are created as spot VM instances. |
| `node_pool.node_config.storage_pools` | `["list","string"]` | optional | The list of Storage Pools where boot disks are provisioned. |
| `node_pool.node_config.tags` | `["list","string"]` | optional | The list of instance tags applied to all nodes. |
| `node_pool.node_config.advanced_machine_features` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_pool.node_config.advanced_machine_features.enable_nested_virtualization` | `"bool"` | optional | Whether the node should have nested virtualization enabled. |
| `node_pool.node_config.advanced_machine_features.performance_monitoring_unit` | `"string"` | optional | Level of Performance Monitoring Unit (PMU) requested. If unset, no access to the PMU is assumed. |
| `node_pool.node_config.advanced_machine_features.threads_per_core` | `"number"` | required | The number of threads per physical core. To disable simultaneous multithreading (SMT) set this to 1. If unset, the maximum number of threads supported per core by the underlying processor is assumed. |
| `node_pool.node_config.boot_disk` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_pool.node_config.boot_disk.disk_type` | `"string"` | optional, computed/defaultable | Type of the disk attached to each node. Such as pd-standard, pd-balanced or pd-ssd |
| `node_pool.node_config.boot_disk.provisioned_iops` | `"number"` | optional, computed/defaultable | Configured IOPs provisioning. Only valid with disk type hyperdisk-balanced. |
| `node_pool.node_config.boot_disk.provisioned_throughput` | `"number"` | optional, computed/defaultable | Configured throughput provisioning. Only valid with disk type hyperdisk-balanced. |
| `node_pool.node_config.boot_disk.size_gb` | `"number"` | optional, computed/defaultable | Size of the disk attached to each node, specified in GB. The smallest allowed disk size is 10GB. |
| `node_pool.node_config.confidential_nodes` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_pool.node_config.confidential_nodes.confidential_instance_type` | `"string"` | optional | Defines the type of technology used by the confidential node. |
| `node_pool.node_config.confidential_nodes.enabled` | `"bool"` | required | Whether Confidential Nodes feature is enabled for all nodes in this pool. |
| `node_pool.node_config.containerd_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_pool.node_config.containerd_config.private_registry_access_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_pool.node_config.containerd_config.private_registry_access_config.enabled` | `"bool"` | required | Whether or not private registries are configured. |
| `node_pool.node_config.containerd_config.private_registry_access_config.certificate_authority_domain_config` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `node_pool.node_config.containerd_config.private_registry_access_config.certificate_authority_domain_config.fqdns` | `["list","string"]` | required | List of fully-qualified-domain-names. IPv4s and port specification are supported. |
| `node_pool.node_config.containerd_config.private_registry_access_config.certificate_authority_domain_config.gcp_secret_manager_certificate_config` | nested block | list; min=1; max=1 | Consult provider docs for interactions |
| `node_pool.node_config.containerd_config.private_registry_access_config.certificate_authority_domain_config.gcp_secret_manager_certificate_config.secret_uri` | `"string"` | required | URI for the secret that hosts a certificate. Must be in the format 'projects/PROJECT_NUM/secrets/SECRET_NAME/versions/VERSION_OR_LATEST'. |
| `node_pool.node_config.ephemeral_storage_local_ssd_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_pool.node_config.ephemeral_storage_local_ssd_config.data_cache_count` | `"number"` | optional | Number of local SSDs to be utilized for GKE Data Cache. Uses NVMe interfaces. |
| `node_pool.node_config.ephemeral_storage_local_ssd_config.local_ssd_count` | `"number"` | required | Number of local SSDs to use to back ephemeral storage. Uses NVMe interfaces. Each local SSD must be 375 or 3000 GB in size, and all local SSDs must share the same size. |
| `node_pool.node_config.fast_socket` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_pool.node_config.fast_socket.enabled` | `"bool"` | required | Whether or not NCCL Fast Socket is enabled |
| `node_pool.node_config.gcfs_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_pool.node_config.gcfs_config.enabled` | `"bool"` | required | Whether or not GCFS is enabled |
| `node_pool.node_config.guest_accelerator` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `node_pool.node_config.guest_accelerator.count` | `"number"` | required | The number of the accelerator cards exposed to an instance. |
| `node_pool.node_config.guest_accelerator.gpu_partition_size` | `"string"` | optional | Size of partitions to create on the GPU. Valid values are described in the NVIDIA mig user guide (https://docs.nvidia.com/datacenter/tesla/mig-user-guide/#partitioning) |
| `node_pool.node_config.guest_accelerator.type` | `"string"` | required | The accelerator type resource name. |
| `node_pool.node_config.guest_accelerator.gpu_driver_installation_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_pool.node_config.guest_accelerator.gpu_driver_installation_config.gpu_driver_version` | `"string"` | required | Mode for how the GPU driver is installed. |
| `node_pool.node_config.guest_accelerator.gpu_sharing_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_pool.node_config.guest_accelerator.gpu_sharing_config.gpu_sharing_strategy` | `"string"` | required | The type of GPU sharing strategy to enable on the GPU node. Possible values are described in the API package (https://pkg.go.dev/google.golang.org/api/container/v1#GPUSharingConfig) |
| `node_pool.node_config.guest_accelerator.gpu_sharing_config.max_shared_clients_per_gpu` | `"number"` | required | The maximum number of containers that can share a GPU. |
| `node_pool.node_config.gvnic` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_pool.node_config.gvnic.enabled` | `"bool"` | required | Whether or not gvnic is enabled |
| `node_pool.node_config.host_maintenance_policy` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_pool.node_config.host_maintenance_policy.maintenance_interval` | `"string"` | required | . |
| `node_pool.node_config.kubelet_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_pool.node_config.kubelet_config.allowed_unsafe_sysctls` | `["list","string"]` | optional | Defines a comma-separated allowlist of unsafe sysctls or sysctl patterns which can be set on the Pods. |
| `node_pool.node_config.kubelet_config.container_log_max_files` | `"number"` | optional | Defines the maximum number of container log files that can be present for a container. |
| `node_pool.node_config.kubelet_config.container_log_max_size` | `"string"` | optional | Defines the maximum size of the container log file before it is rotated. |
| `node_pool.node_config.kubelet_config.cpu_cfs_quota` | `"bool"` | optional, computed/defaultable | Enable CPU CFS quota enforcement for containers that specify CPU limits. |
| `node_pool.node_config.kubelet_config.cpu_cfs_quota_period` | `"string"` | optional | Set the CPU CFS quota period value 'cpu.cfs_period_us'. |
| `node_pool.node_config.kubelet_config.cpu_manager_policy` | `"string"` | optional | Control the CPU management policy on the node. |
| `node_pool.node_config.kubelet_config.eviction_max_pod_grace_period_seconds` | `"number"` | optional | Defines the maximum allowed grace period (in seconds) to use when terminating pods in response to a soft eviction threshold being met. |
| `node_pool.node_config.kubelet_config.image_gc_high_threshold_percent` | `"number"` | optional | Defines the percent of disk usage after which image garbage collection is always run. |
| `node_pool.node_config.kubelet_config.image_gc_low_threshold_percent` | `"number"` | optional | Defines the percent of disk usage before which image garbage collection is never run. Lowest disk usage to garbage collect to. |
| `node_pool.node_config.kubelet_config.image_maximum_gc_age` | `"string"` | optional | Defines the maximum age an image can be unused before it is garbage collected. |
| `node_pool.node_config.kubelet_config.image_minimum_gc_age` | `"string"` | optional | Defines the minimum age for an unused image before it is garbage collected. |
| `node_pool.node_config.kubelet_config.insecure_kubelet_readonly_port_enabled` | `"string"` | optional, computed/defaultable | Controls whether the kubelet read-only port is enabled. It is strongly recommended to set this to `FALSE`. Possible values: `TRUE`, `FALSE`. |
| `node_pool.node_config.kubelet_config.max_parallel_image_pulls` | `"number"` | optional, computed/defaultable | Set the maximum number of image pulls in parallel. |
| `node_pool.node_config.kubelet_config.pod_pids_limit` | `"number"` | optional | Controls the maximum number of processes allowed to run in a pod. |
| `node_pool.node_config.kubelet_config.single_process_oom_kill` | `"bool"` | optional | Defines whether to enable single process OOM killer. |
| `node_pool.node_config.kubelet_config.eviction_minimum_reclaim` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_pool.node_config.kubelet_config.eviction_minimum_reclaim.imagefs_available` | `"string"` | optional | Defines percentage of minimum reclaim for imagefs.available. |
| `node_pool.node_config.kubelet_config.eviction_minimum_reclaim.imagefs_inodes_free` | `"string"` | optional | Defines percentage of minimum reclaim for imagefs.inodesFree. |
| `node_pool.node_config.kubelet_config.eviction_minimum_reclaim.memory_available` | `"string"` | optional | Defines percentage of minimum reclaim for memory.available. |
| `node_pool.node_config.kubelet_config.eviction_minimum_reclaim.nodefs_available` | `"string"` | optional | Defines percentage of minimum reclaim for nodefs.available. |
| `node_pool.node_config.kubelet_config.eviction_minimum_reclaim.nodefs_inodes_free` | `"string"` | optional | Defines percentage of minimum reclaim for nodefs.inodesFree. |
| `node_pool.node_config.kubelet_config.eviction_minimum_reclaim.pid_available` | `"string"` | optional | Defines percentage of minimum reclaim for pid.available. |
| `node_pool.node_config.kubelet_config.eviction_soft` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_pool.node_config.kubelet_config.eviction_soft.imagefs_available` | `"string"` | optional | Defines percentage of soft eviction threshold for imagefs.available. |
| `node_pool.node_config.kubelet_config.eviction_soft.imagefs_inodes_free` | `"string"` | optional | Defines percentage of soft eviction threshold for imagefs.inodesFree. |
| `node_pool.node_config.kubelet_config.eviction_soft.memory_available` | `"string"` | optional | Defines quantity of soft eviction threshold for memory.available. |
| `node_pool.node_config.kubelet_config.eviction_soft.nodefs_available` | `"string"` | optional | Defines percentage of soft eviction threshold for nodefs.available. |
| `node_pool.node_config.kubelet_config.eviction_soft.nodefs_inodes_free` | `"string"` | optional | Defines percentage of soft eviction threshold for nodefs.inodesFree. |
| `node_pool.node_config.kubelet_config.eviction_soft.pid_available` | `"string"` | optional | Defines percentage of soft eviction threshold for pid.available. |
| `node_pool.node_config.kubelet_config.eviction_soft_grace_period` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_pool.node_config.kubelet_config.eviction_soft_grace_period.imagefs_available` | `"string"` | optional | Defines grace period for the imagefs.available soft eviction threshold |
| `node_pool.node_config.kubelet_config.eviction_soft_grace_period.imagefs_inodes_free` | `"string"` | optional | Defines grace period for the imagefs.inodesFree soft eviction threshold. |
| `node_pool.node_config.kubelet_config.eviction_soft_grace_period.memory_available` | `"string"` | optional | Defines grace period for the memory.available soft eviction threshold. |
| `node_pool.node_config.kubelet_config.eviction_soft_grace_period.nodefs_available` | `"string"` | optional | Defines grace period for the nodefs.available soft eviction threshold. |
| `node_pool.node_config.kubelet_config.eviction_soft_grace_period.nodefs_inodes_free` | `"string"` | optional | Defines grace period for the nodefs.inodesFree soft eviction threshold. |
| `node_pool.node_config.kubelet_config.eviction_soft_grace_period.pid_available` | `"string"` | optional | Defines grace period for the pid.available soft eviction threshold. |
| `node_pool.node_config.kubelet_config.memory_manager` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_pool.node_config.kubelet_config.memory_manager.policy` | `"string"` | optional, computed/defaultable | The Memory Manager policy to use. This policy guides how memory and hugepages are allocated and managed for pods on the node, influencing NUMA affinity. |
| `node_pool.node_config.kubelet_config.topology_manager` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_pool.node_config.kubelet_config.topology_manager.policy` | `"string"` | optional, computed/defaultable | The Topology Manager policy to use. This policy dictates how resource alignment is handled on the node. |
| `node_pool.node_config.kubelet_config.topology_manager.scope` | `"string"` | optional, computed/defaultable | The Topology Manager scope, defining the granularity at which policy decisions are applied. Valid values are "container" (resources are aligned per container within a pod) or "pod" (resources are aligned for the entire pod). |
| `node_pool.node_config.linux_node_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_pool.node_config.linux_node_config.cgroup_mode` | `"string"` | optional, computed/defaultable | cgroupMode specifies the cgroup mode to be used on the node. |
| `node_pool.node_config.linux_node_config.sysctls` | `["map","string"]` | optional | The Linux kernel parameters to be applied to the nodes and all pods running on the nodes. |
| `node_pool.node_config.linux_node_config.transparent_hugepage_defrag` | `"string"` | optional | The Linux kernel transparent hugepage defrag setting. |
| `node_pool.node_config.linux_node_config.transparent_hugepage_enabled` | `"string"` | optional, computed/defaultable | The Linux kernel transparent hugepage setting. |
| `node_pool.node_config.linux_node_config.hugepages_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_pool.node_config.linux_node_config.hugepages_config.hugepage_size_1g` | `"number"` | optional | Amount of 1G hugepages. |
| `node_pool.node_config.linux_node_config.hugepages_config.hugepage_size_2m` | `"number"` | optional | Amount of 2M hugepages. |
| `node_pool.node_config.local_nvme_ssd_block_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_pool.node_config.local_nvme_ssd_block_config.local_ssd_count` | `"number"` | required | Number of raw-block local NVMe SSD disks to be attached to the node. Each local SSD is 375 GB in size. |
| `node_pool.node_config.reservation_affinity` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_pool.node_config.reservation_affinity.consume_reservation_type` | `"string"` | required | Corresponds to the type of reservation consumption. |
| `node_pool.node_config.reservation_affinity.key` | `"string"` | optional | The label key of a reservation resource. |
| `node_pool.node_config.reservation_affinity.values` | `["set","string"]` | optional | The label values of the reservation resource. |
| `node_pool.node_config.secondary_boot_disks` | nested block | list; min=0; max=127 | Consult provider docs for interactions |
| `node_pool.node_config.secondary_boot_disks.disk_image` | `"string"` | required | Disk image to create the secondary boot disk from |
| `node_pool.node_config.secondary_boot_disks.mode` | `"string"` | optional | Mode for how the secondary boot disk is used. |
| `node_pool.node_config.shielded_instance_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_pool.node_config.shielded_instance_config.enable_integrity_monitoring` | `"bool"` | optional | Defines whether the instance has integrity monitoring enabled. |
| `node_pool.node_config.shielded_instance_config.enable_secure_boot` | `"bool"` | optional | Defines whether the instance has Secure Boot enabled. |
| `node_pool.node_config.sole_tenant_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_pool.node_config.sole_tenant_config.min_node_cpus` | `"number"` | optional | Specifies the minimum number of vCPUs that each sole tenant node must have to use CPU overcommit. If not specified, the CPU overcommit feature is disabled. |
| `node_pool.node_config.sole_tenant_config.node_affinity` | nested block | set; min=1; max=unspecified | Consult provider docs for interactions |
| `node_pool.node_config.sole_tenant_config.node_affinity.key` | `"string"` | required | . |
| `node_pool.node_config.sole_tenant_config.node_affinity.operator` | `"string"` | required | . |
| `node_pool.node_config.sole_tenant_config.node_affinity.values` | `["list","string"]` | required | . |
| `node_pool.node_config.taint` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `node_pool.node_config.taint.effect` | `"string"` | required | Effect for taint. |
| `node_pool.node_config.taint.key` | `"string"` | required | Key for taint. |
| `node_pool.node_config.taint.value` | `"string"` | required | Value for taint. |
| `node_pool.node_config.windows_node_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_pool.node_config.windows_node_config.osversion` | `"string"` | optional | The OS Version of the windows nodepool.Values are OS_VERSION_UNSPECIFIED,OS_VERSION_LTSC2019 and OS_VERSION_LTSC2022 |
| `node_pool.node_config.workload_metadata_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_pool.node_config.workload_metadata_config.mode` | `"string"` | required | Mode is the configuration for how to expose metadata to workloads running on the node. |
| `node_pool.placement_policy` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_pool.placement_policy.policy_name` | `"string"` | optional | If set, refers to the name of a custom resource policy supplied by the user. The resource policy must be in the same project and region as the node pool. If not found, InvalidArgument error is returned. |
| `node_pool.placement_policy.tpu_topology` | `"string"` | optional | The TPU topology like "2x4" or "2x2x2". https://cloud.google.com/kubernetes-engine/docs/concepts/plan-tpus#topology |
| `node_pool.placement_policy.type` | `"string"` | required | Type defines the type of placement policy |
| `node_pool.queued_provisioning` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_pool.queued_provisioning.enabled` | `"bool"` | required | Whether nodes in this node pool are obtainable solely through the ProvisioningRequest API |
| `node_pool.upgrade_settings` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_pool.upgrade_settings.max_surge` | `"number"` | optional, computed/defaultable | The number of additional nodes that can be added to the node pool during an upgrade. Increasing max_surge raises the number of nodes that can be upgraded simultaneously. Can be set to 0 or greater. |
| `node_pool.upgrade_settings.max_unavailable` | `"number"` | optional, computed/defaultable | The number of nodes that can be simultaneously unavailable during an upgrade. Increasing max_unavailable raises the number of nodes that can be upgraded in parallel. Can be set to 0 or greater. |
| `node_pool.upgrade_settings.strategy` | `"string"` | optional | Update strategy for the given nodepool. |
| `node_pool.upgrade_settings.blue_green_settings` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_pool.upgrade_settings.blue_green_settings.node_pool_soak_duration` | `"string"` | optional, computed/defaultable | Time needed after draining entire blue pool. After this period, blue pool will be cleaned up. |
| `node_pool.upgrade_settings.blue_green_settings.standard_rollout_policy` | nested block | list; min=1; max=1 | Consult provider docs for interactions |
| `node_pool.upgrade_settings.blue_green_settings.standard_rollout_policy.batch_node_count` | `"number"` | optional, computed/defaultable | Number of blue nodes to drain in a batch. |
| `node_pool.upgrade_settings.blue_green_settings.standard_rollout_policy.batch_percentage` | `"number"` | optional, computed/defaultable | Percentage of the blue pool nodes to drain in a batch. |
| `node_pool.upgrade_settings.blue_green_settings.standard_rollout_policy.batch_soak_duration` | `"string"` | optional, computed/defaultable | Soak time after each batch gets drained. |
| `node_pool_auto_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_pool_auto_config.resource_manager_tags` | `["map","string"]` | optional | A map of resource manager tags. Resource manager tag keys and values have the same definition as resource manager tags. Keys must be in the format tagKeys/{tag_key_id}, and values are in the format tagValues/456. The field is ignored (both PUT & PATCH) when empty. |
| `node_pool_auto_config.linux_node_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_pool_auto_config.linux_node_config.cgroup_mode` | `"string"` | optional, computed/defaultable | cgroupMode specifies the cgroup mode to be used on the node. |
| `node_pool_auto_config.network_tags` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_pool_auto_config.network_tags.tags` | `["list","string"]` | optional | List of network tags applied to auto-provisioned node pools. |
| `node_pool_auto_config.node_kubelet_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_pool_auto_config.node_kubelet_config.insecure_kubelet_readonly_port_enabled` | `"string"` | optional, computed/defaultable | Controls whether the kubelet read-only port is enabled. It is strongly recommended to set this to `FALSE`. Possible values: `TRUE`, `FALSE`. |
| `node_pool_defaults` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_pool_defaults.node_config_defaults` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_pool_defaults.node_config_defaults.insecure_kubelet_readonly_port_enabled` | `"string"` | optional, computed/defaultable | Controls whether the kubelet read-only port is enabled. It is strongly recommended to set this to `FALSE`. Possible values: `TRUE`, `FALSE`. |
| `node_pool_defaults.node_config_defaults.logging_variant` | `"string"` | optional, computed/defaultable | Type of logging agent that is used as the default value for node pools in the cluster. Valid values include DEFAULT and MAX_THROUGHPUT. |
| `node_pool_defaults.node_config_defaults.containerd_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_pool_defaults.node_config_defaults.containerd_config.private_registry_access_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_pool_defaults.node_config_defaults.containerd_config.private_registry_access_config.enabled` | `"bool"` | required | Whether or not private registries are configured. |
| `node_pool_defaults.node_config_defaults.containerd_config.private_registry_access_config.certificate_authority_domain_config` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `node_pool_defaults.node_config_defaults.containerd_config.private_registry_access_config.certificate_authority_domain_config.fqdns` | `["list","string"]` | required | List of fully-qualified-domain-names. IPv4s and port specification are supported. |
| `node_pool_defaults.node_config_defaults.containerd_config.private_registry_access_config.certificate_authority_domain_config.gcp_secret_manager_certificate_config` | nested block | list; min=1; max=1 | Consult provider docs for interactions |
| `node_pool_defaults.node_config_defaults.containerd_config.private_registry_access_config.certificate_authority_domain_config.gcp_secret_manager_certificate_config.secret_uri` | `"string"` | required | URI for the secret that hosts a certificate. Must be in the format 'projects/PROJECT_NUM/secrets/SECRET_NAME/versions/VERSION_OR_LATEST'. |
| `node_pool_defaults.node_config_defaults.gcfs_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_pool_defaults.node_config_defaults.gcfs_config.enabled` | `"bool"` | required | Whether or not GCFS is enabled |
| `notification_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `notification_config.pubsub` | nested block | list; min=1; max=1 | Consult provider docs for interactions |
| `notification_config.pubsub.enabled` | `"bool"` | required | Whether or not the notification config is enabled |
| `notification_config.pubsub.topic` | `"string"` | optional | The pubsub topic to push upgrade notifications to. Must be in the same project as the cluster. Must be in the format: projects/{project}/topics/{topic}. |
| `notification_config.pubsub.filter` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `notification_config.pubsub.filter.event_type` | `["list","string"]` | required | Can be used to filter what notifications are sent. Valid values include include UPGRADE_AVAILABLE_EVENT, UPGRADE_EVENT, SECURITY_BULLETIN_EVENT, and UPGRADE_INFO_EVENT |
| `pod_autoscaling` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `pod_autoscaling.hpa_profile` | `"string"` | required | HPA Profile is used to configure the Horizontal Pod Autoscaler (HPA) profile for the cluster. Available options include: - NONE: Customers explicitly opt-out of HPA profiles. - PERFORMANCE: PERFORMANCE is used when customers opt-in to the performance HPA profile. In this profile we support a higher number of HPAs per cluster and faster metrics collection for workload autoscaling. |
| `private_cluster_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `private_cluster_config.enable_private_endpoint` | `"bool"` | optional | When true, the cluster's private endpoint is used as the cluster endpoint and access through the public endpoint is disabled. When false, either endpoint can be used. |
| `private_cluster_config.enable_private_nodes` | `"bool"` | optional | Enables the private cluster feature, creating a private endpoint on the cluster. In a private cluster, nodes only have RFC 1918 private addresses and communicate with the master's private endpoint via private networking. |
| `private_cluster_config.master_ipv4_cidr_block` | `"string"` | optional, computed/defaultable | The IP range in CIDR notation to use for the hosted master network. This range will be used for assigning private IP addresses to the cluster master(s) and the ILB VIP. This range must not overlap with any other ranges in use within the cluster's network, and it must be a /28 subnet. See Private Cluster Limitations for more details. This field only applies to private clusters, when enable_private_nodes is true. |
| `private_cluster_config.peering_name` | `"string"` | computed-only | The name of the peering between this cluster and the Google owned VPC. |
| `private_cluster_config.private_endpoint` | `"string"` | computed-only | The internal IP address of this cluster's master endpoint. |
| `private_cluster_config.private_endpoint_subnetwork` | `"string"` | optional | Subnetwork in cluster's network where master's endpoint will be provisioned. |
| `private_cluster_config.public_endpoint` | `"string"` | computed-only | The external IP address of this cluster's master endpoint. |
| `private_cluster_config.master_global_access_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `private_cluster_config.master_global_access_config.enabled` | `"bool"` | required | Whether the cluster master is accessible globally or not. |
| `rbac_binding_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `rbac_binding_config.enable_insecure_binding_system_authenticated` | `"bool"` | optional | Setting this to true will allow any ClusterRoleBinding and RoleBinding with subjects system:authenticated. |
| `rbac_binding_config.enable_insecure_binding_system_unauthenticated` | `"bool"` | optional | Setting this to true will allow any ClusterRoleBinding and RoleBinding with subjects system:anonymous or system:unauthenticated. |
| `release_channel` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `release_channel.channel` | `"string"` | required | The selected release channel. Accepted values are: * UNSPECIFIED: Not set. * RAPID: Weekly upgrade cadence; Early testers and developers who requires new features. * REGULAR: Multiple per month upgrade cadence; Production users who need features not yet offered in the Stable channel. * STABLE: Every few months upgrade cadence; Production users who need stability above all else, and for whom frequent upgrades are too risky. * EXTENDED: GKE provides extended support for Kubernetes minor versions through the Extended channel. With this channel, you can stay on a minor version for up to 24 months. |
| `resource_usage_export_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `resource_usage_export_config.enable_network_egress_metering` | `"bool"` | optional | Whether to enable network egress metering for this cluster. If enabled, a daemonset will be created in the cluster to meter network egress traffic. |
| `resource_usage_export_config.enable_resource_consumption_metering` | `"bool"` | optional | Whether to enable resource consumption metering on this cluster. When enabled, a table will be created in the resource export BigQuery dataset to store resource consumption data. The resulting table can be joined with the resource usage table or with BigQuery billing export. Defaults to true. |
| `resource_usage_export_config.bigquery_destination` | nested block | list; min=1; max=1 | Consult provider docs for interactions |
| `resource_usage_export_config.bigquery_destination.dataset_id` | `"string"` | required | The ID of a BigQuery Dataset. |
| `secret_manager_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `secret_manager_config.enabled` | `"bool"` | required | Enable the Secret manager csi component. |
| `secret_manager_config.rotation_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `secret_manager_config.rotation_config.enabled` | `"bool"` | required | Enable the Secret manager auto rotation. |
| `secret_manager_config.rotation_config.rotation_interval` | `"string"` | optional, computed/defaultable | The interval between two consecutive rotations. Default rotation interval is 2 minutes |
| `security_posture_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `security_posture_config.mode` | `"string"` | optional, computed/defaultable | Sets the mode of the Kubernetes security posture API's off-cluster features. Available options include DISABLED, BASIC, and ENTERPRISE. |
| `security_posture_config.vulnerability_mode` | `"string"` | optional, computed/defaultable | Sets the mode of the Kubernetes security posture API's workload vulnerability scanning. Available options include VULNERABILITY_DISABLED, VULNERABILITY_BASIC and VULNERABILITY_ENTERPRISE. |
| `service_external_ips_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `service_external_ips_config.enabled` | `"bool"` | required | When enabled, services with external ips specified will be allowed. |
| `timeouts` | nested block | single; min=0; max=unspecified | Consult provider docs for interactions |
| `timeouts.create` | `"string"` | optional | See provider docs |
| `timeouts.delete` | `"string"` | optional | See provider docs |
| `timeouts.read` | `"string"` | optional | See provider docs |
| `timeouts.update` | `"string"` | optional | See provider docs |
| `user_managed_keys_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `user_managed_keys_config.aggregation_ca` | `"string"` | optional | The Certificate Authority Service caPool to use for the aggreation CA in this cluster. |
| `user_managed_keys_config.cluster_ca` | `"string"` | optional | The Certificate Authority Service caPool to use for the cluster CA in this cluster. |
| `user_managed_keys_config.control_plane_disk_encryption_key` | `"string"` | optional | The Cloud KMS cryptoKey to use for Confidential Hyperdisk on the control plane nodes. |
| `user_managed_keys_config.etcd_api_ca` | `"string"` | optional | The Certificate Authority Service caPool to use for the etcd API CA in this cluster. |
| `user_managed_keys_config.etcd_peer_ca` | `"string"` | optional | The Certificate Authority Service caPool to use for the etcd peer CA in this cluster. |
| `user_managed_keys_config.gkeops_etcd_backup_encryption_key` | `"string"` | optional | Resource path of the Cloud KMS cryptoKey to use for encryption of internal etcd backups. |
| `user_managed_keys_config.service_account_signing_keys` | `["set","string"]` | optional | The Cloud KMS cryptoKeyVersions to use for signing service account JWTs issued by this cluster. |
| `user_managed_keys_config.service_account_verification_keys` | `["set","string"]` | optional | The Cloud KMS cryptoKeyVersions to use for verifying service account JWTs issued by this cluster. |
| `vertical_pod_autoscaling` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `vertical_pod_autoscaling.enabled` | `"bool"` | required | Enables vertical pod autoscaling. |
| `workload_identity_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `workload_identity_config.workload_pool` | `"string"` | optional | The workload pool to attach all Kubernetes service accounts to. |
