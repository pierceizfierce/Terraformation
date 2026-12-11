# google_compute_instance: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `allow_stopping_for_update` | `"bool"` | optional | If true, allows Terraform to stop the instance to update its properties. If you try to update a property that requires stopping the instance without setting this field, the update will fail. |
| `can_ip_forward` | `"bool"` | optional | Whether sending and receiving of packets with non-matching source or destination IPs is allowed. |
| `cpu_platform` | `"string"` | computed-only | The CPU platform used by this instance. |
| `creation_timestamp` | `"string"` | computed-only | Creation timestamp in RFC3339 text format. |
| `current_status` | `"string"` | computed-only | Current status of the instance. This could be one of the following values: PROVISIONING, STAGING, RUNNING, STOPPING, SUSPENDING, SUSPENDED, REPAIRING, and TERMINATED. For more information about the status of the instance, see [Instance life cycle](https://cloud.google.com/compute/docs/instances/instance-life-cycle). |
| `deletion_protection` | `"bool"` | optional | Whether deletion protection is enabled on this instance. |
| `description` | `"string"` | optional | A brief description of the resource. |
| `desired_status` | `"string"` | optional | Desired status of the instance. Either "RUNNING", "SUSPENDED" or "TERMINATED". |
| `effective_labels` | `["map","string"]` | computed-only | All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Terraform, other clients and services. |
| `enable_display` | `"bool"` | optional | Whether the instance has virtual displays enabled. |
| `hostname` | `"string"` | optional | A custom hostname for the instance. Must be a fully qualified DNS name and RFC-1035-valid. Valid format is a series of labels 1-63 characters long matching the regular expression [a-z]([-a-z0-9]*[a-z0-9]), concatenated with periods. The entire hostname must not exceed 253 characters. Changing this forces a new resource to be created. |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `instance_id` | `"string"` | computed-only | The server-assigned unique identifier of this instance. |
| `key_revocation_action_type` | `"string"` | optional | Action to be taken when a customer's encryption key is revoked. Supports "STOP" and "NONE", with "NONE" being the default. |
| `label_fingerprint` | `"string"` | computed-only | The unique fingerprint of the labels. |
| `labels` | `["map","string"]` | optional | A set of key/value label pairs assigned to the instance. **Note**: This field is non-authoritative, and will only manage the labels present in your configuration. Please refer to the field 'effective_labels' for all of the labels present on the resource. |
| `machine_type` | `"string"` | required | The machine type to create. |
| `metadata` | `["map","string"]` | optional | Metadata key/value pairs made available within the instance. |
| `metadata_fingerprint` | `"string"` | computed-only | The unique fingerprint of the metadata. |
| `metadata_startup_script` | `"string"` | optional | Metadata startup scripts made available within the instance. |
| `min_cpu_platform` | `"string"` | optional, computed/defaultable | The minimum CPU platform specified for the VM instance. |
| `name` | `"string"` | required | The name of the instance. One of name or self_link must be provided. |
| `project` | `"string"` | optional, computed/defaultable | The ID of the project in which the resource belongs. If self_link is provided, this value is ignored. If neither self_link nor project are provided, the provider project is used. |
| `resource_policies` | `["list","string"]` | optional | A list of self_links of resource policies to attach to the instance. Currently a max of 1 resource policy is supported. |
| `self_link` | `"string"` | computed-only | The URI of the created resource. |
| `tags` | `["set","string"]` | optional | The list of tags attached to the instance. |
| `tags_fingerprint` | `"string"` | computed-only | The unique fingerprint of the tags. |
| `terraform_labels` | `["map","string"]` | computed-only | The combination of labels configured directly on the resource and default labels configured on the provider. |
| `zone` | `"string"` | optional, computed/defaultable | The zone of the instance. If self_link is provided, this value is ignored. If neither self_link nor zone are provided, the provider zone is used. |
| `advanced_machine_features` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `advanced_machine_features.enable_nested_virtualization` | `"bool"` | optional | Whether to enable nested virtualization or not. |
| `advanced_machine_features.enable_uefi_networking` | `"bool"` | optional | Whether to enable UEFI networking for the instance. |
| `advanced_machine_features.performance_monitoring_unit` | `"string"` | optional | The PMU is a hardware component within the CPU core that monitors how the processor runs code. Valid values for the level of PMU are "STANDARD", "ENHANCED", and "ARCHITECTURAL". |
| `advanced_machine_features.threads_per_core` | `"number"` | optional | The number of threads per physical core. To disable simultaneous multithreading (SMT) set this to 1. If unset, the maximum number of threads supported per core by the underlying processor is assumed. |
| `advanced_machine_features.turbo_mode` | `"string"` | optional | Turbo frequency mode to use for the instance. Currently supported modes is "ALL_CORE_MAX". |
| `advanced_machine_features.visible_core_count` | `"number"` | optional | The number of physical cores to expose to an instance. Multiply by the number of threads per core to compute the total number of virtual CPUs to expose to the instance. If unset, the number of cores is inferred from the instance\'s nominal CPU count and the underlying platform\'s SMT width. |
| `attached_disk` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `attached_disk.device_name` | `"string"` | optional, computed/defaultable | Name with which the attached disk is accessible under /dev/disk/by-id/ |
| `attached_disk.disk_encryption_key_raw` | `"string"` | optional, sensitive | A 256-bit customer-supplied encryption key, encoded in RFC 4648 base64 to encrypt this disk. Only one of kms_key_self_link, disk_encryption_key_rsa and disk_encryption_key_raw may be set. |
| `attached_disk.disk_encryption_key_rsa` | `"string"` | optional, sensitive | Specifies an RFC 4648 base64 encoded, RSA-wrapped 2048-bit customer-supplied encryption key to either encrypt or decrypt this resource. Only one of kms_key_self_link, disk_encryption_key_rsa and disk_encryption_key_raw may be set. |
| `attached_disk.disk_encryption_key_sha256` | `"string"` | computed-only | The RFC 4648 base64 encoded SHA-256 hash of the customer-supplied encryption key that protects this resource. |
| `attached_disk.disk_encryption_service_account` | `"string"` | optional | The service account being used for the encryption request for the given KMS key. If absent, the Compute Engine default service account is used |
| `attached_disk.force_attach` | `"bool"` | optional | Whether to force attach the regional disk even if it's currently attached to another instance. If you try to force attach a zonal disk to an instance, you will receive an error. Setting this parameter cause VM recreation. |
| `attached_disk.kms_key_self_link` | `"string"` | optional, computed/defaultable | The self_link of the encryption key that is stored in Google Cloud KMS to encrypt this disk. Only one of kms_key_self_link, disk_encryption_key_rsa and disk_encryption_key_raw may be set. |
| `attached_disk.mode` | `"string"` | optional | Read/write mode for the disk. One of "READ_ONLY" or "READ_WRITE". |
| `attached_disk.source` | `"string"` | required | The name or self_link of the disk attached to this instance. |
| `boot_disk` | nested block | list; min=1; max=1 | Consult provider docs for interactions |
| `boot_disk.auto_delete` | `"bool"` | optional | Whether the disk will be auto-deleted when the instance is deleted. |
| `boot_disk.device_name` | `"string"` | optional, computed/defaultable | Name with which attached disk will be accessible under /dev/disk/by-id/ |
| `boot_disk.disk_encryption_key_raw` | `"string"` | optional, sensitive | A 256-bit customer-supplied encryption key, encoded in RFC 4648 base64 to encrypt this disk. Only one of kms_key_self_link, disk_encryption_key_raw and disk_encryption_key_rsa may be set. |
| `boot_disk.disk_encryption_key_rsa` | `"string"` | optional, sensitive | Specifies an RFC 4648 base64 encoded, RSA-wrapped 2048-bit customer-supplied encryption key to either encrypt or decrypt this resource. Only one of kms_key_self_link, disk_encryption_key_raw and disk_encryption_key_rsa may be set. |
| `boot_disk.disk_encryption_key_sha256` | `"string"` | computed-only | The RFC 4648 base64 encoded SHA-256 hash of the customer-supplied encryption key that protects this resource. |
| `boot_disk.disk_encryption_service_account` | `"string"` | optional | The service account being used for the encryption request for the given KMS key. If absent, the Compute Engine default service account is used |
| `boot_disk.force_attach` | `"bool"` | optional | Whether to force attach the regional disk even if it's currently attached to another instance. If you try to force attach a zonal disk to an instance, you will receive an error. Setting this parameter cause VM recreation. |
| `boot_disk.guest_os_features` | `["list","string"]` | optional, computed/defaultable | A list of features to enable on the guest operating system. Applicable only for bootable images. |
| `boot_disk.interface` | `"string"` | optional | The disk interface used for attaching this disk. One of SCSI or NVME. (This field is shared with attached_disk and only used for specific cases, please don't specify this field without advice from Google.) |
| `boot_disk.kms_key_self_link` | `"string"` | optional, computed/defaultable | The self_link of the encryption key that is stored in Google Cloud KMS to encrypt this disk. Only one of kms_key_self_link, disk_encryption_key_raw and disk_encryption_key_rsa may be set. |
| `boot_disk.mode` | `"string"` | optional | Read/write mode for the disk. One of "READ_ONLY" or "READ_WRITE". |
| `boot_disk.source` | `"string"` | optional, computed/defaultable | The name or self_link of the disk attached to this instance. |
| `boot_disk.initialize_params` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `boot_disk.initialize_params.architecture` | `"string"` | optional, computed/defaultable | The architecture of the disk. One of "X86_64" or "ARM64". |
| `boot_disk.initialize_params.enable_confidential_compute` | `"bool"` | optional | A flag to enable confidential compute mode on boot disk |
| `boot_disk.initialize_params.image` | `"string"` | optional, computed/defaultable | The image from which this disk was initialised. |
| `boot_disk.initialize_params.labels` | `["map","string"]` | optional, computed/defaultable | A set of key/value label pairs assigned to the disk. |
| `boot_disk.initialize_params.provisioned_iops` | `"number"` | optional, computed/defaultable | Indicates how many IOPS to provision for the disk. This sets the number of I/O operations per second that the disk can handle. |
| `boot_disk.initialize_params.provisioned_throughput` | `"number"` | optional, computed/defaultable | Indicates how much throughput to provision for the disk. This sets the number of throughput mb per second that the disk can handle. |
| `boot_disk.initialize_params.resource_manager_tags` | `["map","string"]` | optional | A map of resource manager tags. Resource manager tag keys and values have the same definition as resource manager tags. Keys must be in the format tagKeys/{tag_key_id}, and values are in the format tagValues/456. The field is ignored (both PUT & PATCH) when empty. |
| `boot_disk.initialize_params.resource_policies` | `["list","string"]` | optional, computed/defaultable | A list of self_links of resource policies to attach to the instance's boot disk. Modifying this list will cause the instance to recreate. Currently a max of 1 resource policy is supported. |
| `boot_disk.initialize_params.size` | `"number"` | optional, computed/defaultable | The size of the image in gigabytes. |
| `boot_disk.initialize_params.snapshot` | `"string"` | optional, computed/defaultable | The snapshot from which this disk was initialised. |
| `boot_disk.initialize_params.storage_pool` | `"string"` | optional | The URL of the storage pool in which the new disk is created |
| `boot_disk.initialize_params.type` | `"string"` | optional, computed/defaultable | The Google Compute Engine disk type. Such as pd-standard, pd-ssd or pd-balanced. |
| `boot_disk.initialize_params.source_image_encryption_key` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `boot_disk.initialize_params.source_image_encryption_key.kms_key_self_link` | `"string"` | optional, computed/defaultable | The self link of the encryption key that is stored in Google Cloud KMS. Only one of kms_key_self_link, rsa_encrypted_key and raw_key may be set. |
| `boot_disk.initialize_params.source_image_encryption_key.kms_key_service_account` | `"string"` | optional | The service account being used for the encryption request for the given KMS key. If absent, the Compute Engine default service account is used. |
| `boot_disk.initialize_params.source_image_encryption_key.raw_key` | `"string"` | optional, sensitive | Specifies a 256-bit customer-supplied encryption key, encoded in RFC 4648 base64 to either encrypt or decrypt this resource. Only one of kms_key_self_link, rsa_encrypted_key and raw_key may be set. |
| `boot_disk.initialize_params.source_image_encryption_key.rsa_encrypted_key` | `"string"` | optional, sensitive | Specifies an RFC 4648 base64 encoded, RSA-wrapped 2048-bit customer-supplied encryption key to either encrypt or decrypt this resource. Only one of kms_key_self_link, rsa_encrypted_key and raw_key may be set. |
| `boot_disk.initialize_params.source_image_encryption_key.sha256` | `"string"` | computed-only | The SHA256 hash of the encryption key used to encrypt this disk. |
| `boot_disk.initialize_params.source_snapshot_encryption_key` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `boot_disk.initialize_params.source_snapshot_encryption_key.kms_key_self_link` | `"string"` | optional, computed/defaultable | The self link of the encryption key that is stored in Google Cloud KMS. Only one of kms_key_self_link, rsa_encrypted_key and raw_key may be set. |
| `boot_disk.initialize_params.source_snapshot_encryption_key.kms_key_service_account` | `"string"` | optional | The service account being used for the encryption request for the given KMS key. If absent, the Compute Engine default service account is used. |
| `boot_disk.initialize_params.source_snapshot_encryption_key.raw_key` | `"string"` | optional, sensitive | Specifies a 256-bit customer-supplied encryption key, encoded in RFC 4648 base64 to either encrypt or decrypt this resource. Only one of kms_key_self_link, rsa_encrypted_key and raw_key may be set. |
| `boot_disk.initialize_params.source_snapshot_encryption_key.rsa_encrypted_key` | `"string"` | optional, sensitive | Specifies an RFC 4648 base64 encoded, RSA-wrapped 2048-bit customer-supplied encryption key to either encrypt or decrypt this resource. Only one of kms_key_self_link, rsa_encrypted_key and raw_key may be set. |
| `boot_disk.initialize_params.source_snapshot_encryption_key.sha256` | `"string"` | computed-only | The SHA256 hash of the encryption key used to encrypt this disk. |
| `confidential_instance_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `confidential_instance_config.confidential_instance_type` | `"string"` | optional | The confidential computing technology the instance uses. SEV is an AMD feature. TDX is an Intel feature. One of the following values is required: SEV, SEV_SNP, TDX. If SEV_SNP, min_cpu_platform = "AMD Milan" is currently required. |
| `confidential_instance_config.enable_confidential_compute` | `"bool"` | optional | Defines whether the instance should have confidential compute enabled. Field will be deprecated in a future release |
| `guest_accelerator` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `guest_accelerator.count` | `"number"` | required | The number of the guest accelerator cards exposed to this instance. |
| `guest_accelerator.type` | `"string"` | required | The accelerator type resource exposed to this instance. E.g. nvidia-tesla-k80. |
| `instance_encryption_key` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `instance_encryption_key.kms_key_self_link` | `"string"` | optional, computed/defaultable | The self link of the encryption key that is stored in Google Cloud KMS. |
| `instance_encryption_key.kms_key_service_account` | `"string"` | optional | The service account being used for the encryption request for the given KMS key. If absent, the Compute Engine default service account is used. |
| `instance_encryption_key.sha256` | `"string"` | computed-only | The SHA256 hash of the customer's encryption key. |
| `network_interface` | nested block | list; min=1; max=unspecified | Consult provider docs for interactions |
| `network_interface.internal_ipv6_prefix_length` | `"number"` | optional, computed/defaultable | The prefix length of the primary internal IPv6 range. |
| `network_interface.ipv6_access_type` | `"string"` | computed-only | One of EXTERNAL, INTERNAL to indicate whether the IP can be accessed from the Internet. This field is always inherited from its subnetwork. |
| `network_interface.ipv6_address` | `"string"` | optional, computed/defaultable | An IPv6 internal network address for this network interface. If not specified, Google Cloud will automatically assign an internal IPv6 address from the instance's subnetwork. |
| `network_interface.name` | `"string"` | computed-only | The name of the interface |
| `network_interface.network` | `"string"` | optional, computed/defaultable | The name or self_link of the network attached to this interface. |
| `network_interface.network_attachment` | `"string"` | optional, computed/defaultable | The URL of the network attachment that this interface should connect to in the following format: projects/{projectNumber}/regions/{region_name}/networkAttachments/{network_attachment_name}. |
| `network_interface.network_ip` | `"string"` | optional, computed/defaultable | The private IP address assigned to the instance. |
| `network_interface.nic_type` | `"string"` | optional | The type of vNIC to be used on this interface. Possible values:GVNIC, VIRTIO_NET, IDPF, MRDMA, and IRDMA |
| `network_interface.queue_count` | `"number"` | optional | The networking queue count that's specified by users for the network interface. Both Rx and Tx queues will be set to this number. It will be empty if not specified. |
| `network_interface.stack_type` | `"string"` | optional, computed/defaultable | The stack type for this network interface to identify whether the IPv6 feature is enabled or not. If not specified, IPV4_ONLY will be used. |
| `network_interface.subnetwork` | `"string"` | optional, computed/defaultable | The name or self_link of the subnetwork attached to this interface. |
| `network_interface.subnetwork_project` | `"string"` | optional, computed/defaultable | The project in which the subnetwork belongs. |
| `network_interface.access_config` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `network_interface.access_config.nat_ip` | `"string"` | optional, computed/defaultable | The IP address that is be 1:1 mapped to the instance's network ip. |
| `network_interface.access_config.network_tier` | `"string"` | optional, computed/defaultable | The networking tier used for configuring this instance. One of PREMIUM or STANDARD. |
| `network_interface.access_config.public_ptr_domain_name` | `"string"` | optional | The DNS domain name for the public PTR record. |
| `network_interface.alias_ip_range` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `network_interface.alias_ip_range.ip_cidr_range` | `"string"` | required | The IP CIDR range represented by this alias IP range. |
| `network_interface.alias_ip_range.subnetwork_range_name` | `"string"` | optional | The subnetwork secondary range name specifying the secondary range from which to allocate the IP CIDR range for this alias IP range. |
| `network_interface.ipv6_access_config` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `network_interface.ipv6_access_config.external_ipv6` | `"string"` | optional, computed/defaultable | The first IPv6 address of the external IPv6 range associated with this instance, prefix length is stored in externalIpv6PrefixLength in ipv6AccessConfig. To use a static external IP address, it must be unused and in the same region as the instance's zone. If not specified, Google Cloud will automatically assign an external IPv6 address from the instance's subnetwork. |
| `network_interface.ipv6_access_config.external_ipv6_prefix_length` | `"string"` | optional, computed/defaultable | The prefix length of the external IPv6 range. |
| `network_interface.ipv6_access_config.name` | `"string"` | optional, computed/defaultable | The name of this access configuration. In ipv6AccessConfigs, the recommended name is External IPv6. |
| `network_interface.ipv6_access_config.network_tier` | `"string"` | required | The service-level to be provided for IPv6 traffic when the subnet has an external subnet. Only PREMIUM tier is valid for IPv6 |
| `network_interface.ipv6_access_config.public_ptr_domain_name` | `"string"` | optional | The domain name to be used when creating DNSv6 records for the external IPv6 ranges. |
| `network_performance_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `network_performance_config.total_egress_bandwidth_tier` | `"string"` | required | The egress bandwidth tier to enable. Possible values:TIER_1, DEFAULT |
| `params` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `params.resource_manager_tags` | `["map","string"]` | optional | A map of resource manager tags. Resource manager tag keys and values have the same definition as resource manager tags. Keys must be in the format tagKeys/{tag_key_id}, and values are in the format tagValues/456. The field is ignored (both PUT & PATCH) when empty. |
| `reservation_affinity` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `reservation_affinity.type` | `"string"` | required | The type of reservation from which this instance can consume resources. |
| `reservation_affinity.specific_reservation` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `reservation_affinity.specific_reservation.key` | `"string"` | required | Corresponds to the label key of a reservation resource. To target a SPECIFIC_RESERVATION by name, specify compute.googleapis.com/reservation-name as the key and specify the name of your reservation as the only value. |
| `reservation_affinity.specific_reservation.values` | `["list","string"]` | required | Corresponds to the label values of a reservation resource. |
| `scheduling` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `scheduling.automatic_restart` | `"bool"` | optional | Specifies if the instance should be restarted if it was terminated by Compute Engine (not a user). |
| `scheduling.availability_domain` | `"number"` | optional | Specifies the availability domain, which this instance should be scheduled on. |
| `scheduling.instance_termination_action` | `"string"` | optional | Specifies the action GCE should take when SPOT VM is preempted. |
| `scheduling.min_node_cpus` | `"number"` | optional | See provider docs |
| `scheduling.on_host_maintenance` | `"string"` | optional, computed/defaultable | Describes maintenance behavior for the instance. One of MIGRATE or TERMINATE, |
| `scheduling.preemptible` | `"bool"` | optional | Whether the instance is preemptible. |
| `scheduling.provisioning_model` | `"string"` | optional, computed/defaultable | Whether the instance is spot. If this is set as SPOT. |
| `scheduling.termination_time` | `"string"` | optional | Specifies the timestamp, when the instance will be terminated, in RFC3339 text format. If specified, the instance termination action will be performed at the termination time. |
| `scheduling.local_ssd_recovery_timeout` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `scheduling.local_ssd_recovery_timeout.nanos` | `"number"` | optional | Span of time that's a fraction of a second at nanosecond resolution. Durations less than one second are represented with a 0 seconds field and a positive nanos field. Must be from 0 to 999,999,999 inclusive. |
| `scheduling.local_ssd_recovery_timeout.seconds` | `"number"` | required | Span of time at a resolution of a second. Must be from 0 to 315,576,000,000 inclusive. |
| `scheduling.max_run_duration` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `scheduling.max_run_duration.nanos` | `"number"` | optional | Span of time that's a fraction of a second at nanosecond resolution. Durations less than one second are represented with a 0 seconds field and a positive nanos field. Must be from 0 to 999,999,999 inclusive. |
| `scheduling.max_run_duration.seconds` | `"number"` | required | Span of time at a resolution of a second. Must be from 0 to 315,576,000,000 inclusive. |
| `scheduling.node_affinities` | nested block | set; min=0; max=unspecified | Consult provider docs for interactions |
| `scheduling.node_affinities.key` | `"string"` | required | See provider docs |
| `scheduling.node_affinities.operator` | `"string"` | required | See provider docs |
| `scheduling.node_affinities.values` | `["set","string"]` | required | See provider docs |
| `scheduling.on_instance_stop_action` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `scheduling.on_instance_stop_action.discard_local_ssd` | `"bool"` | optional | If true, the contents of any attached Local SSD disks will be discarded. |
| `scratch_disk` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `scratch_disk.device_name` | `"string"` | optional, computed/defaultable | Name with which the attached disk is accessible under /dev/disk/by-id/ |
| `scratch_disk.interface` | `"string"` | required | The disk interface used for attaching this disk. One of SCSI or NVME. |
| `scratch_disk.size` | `"number"` | optional | The size of the disk in gigabytes. One of 375 or 3000. |
| `service_account` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `service_account.email` | `"string"` | optional, computed/defaultable | The service account e-mail address. |
| `service_account.scopes` | `["set","string"]` | required | A list of service scopes. |
| `shielded_instance_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `shielded_instance_config.enable_integrity_monitoring` | `"bool"` | optional | Whether integrity monitoring is enabled for the instance. |
| `shielded_instance_config.enable_secure_boot` | `"bool"` | optional | Whether secure boot is enabled for the instance. |
| `shielded_instance_config.enable_vtpm` | `"bool"` | optional | Whether the instance uses vTPM. |
| `timeouts` | nested block | single; min=0; max=unspecified | Consult provider docs for interactions |
| `timeouts.create` | `"string"` | optional | See provider docs |
| `timeouts.delete` | `"string"` | optional | See provider docs |
| `timeouts.update` | `"string"` | optional | See provider docs |
