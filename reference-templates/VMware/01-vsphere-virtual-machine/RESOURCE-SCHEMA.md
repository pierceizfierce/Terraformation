# vsphere_virtual_machine: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `alternate_guest_name` | `"string"` | optional | The guest name for the operating system when guest_id is otherGuest or otherGuest64. |
| `annotation` | `"string"` | optional, computed/defaultable | User-provided description of the virtual machine. |
| `boot_delay` | `"number"` | optional | The number of milliseconds to wait before starting the boot sequence. |
| `boot_retry_delay` | `"number"` | optional | The number of milliseconds to wait before retrying the boot sequence. This only valid if boot_retry_enabled is true. |
| `boot_retry_enabled` | `"bool"` | optional | If set to true, a virtual machine that fails to boot will try again after the delay defined in boot_retry_delay. |
| `change_version` | `"string"` | computed-only | A unique identifier for a given version of the last configuration applied, such the timestamp of the last update to the configuration. |
| `cpu_hot_add_enabled` | `"bool"` | optional | Allow CPUs to be added to this virtual machine while it is running. |
| `cpu_hot_remove_enabled` | `"bool"` | optional | Allow CPUs to be added to this virtual machine while it is running. |
| `cpu_limit` | `"number"` | optional | The maximum amount of memory (in MB) or CPU (in MHz) that this virtual machine can consume, regardless of available resources. |
| `cpu_performance_counters_enabled` | `"bool"` | optional | Enable CPU performance counters on this virtual machine. |
| `cpu_reservation` | `"number"` | optional | The amount of memory (in MB) or CPU (in MHz) that this virtual machine is guaranteed. |
| `cpu_share_count` | `"number"` | optional, computed/defaultable | The amount of shares to allocate to cpu for a custom share level. |
| `cpu_share_level` | `"string"` | optional | The allocation level for cpu resources. Can be one of high, low, normal, or custom. |
| `custom_attributes` | `["map","string"]` | optional | A list of custom attributes to set on this resource. |
| `datacenter_id` | `"string"` | optional | The ID of the datacenter where the VM is to be created. |
| `datastore_cluster_id` | `"string"` | optional | The ID of a datastore cluster to put the virtual machine in. |
| `datastore_id` | `"string"` | optional, computed/defaultable | The ID of the virtual machine's datastore. The virtual machine configuration is placed here, along with any virtual disks that are created without datastores. |
| `default_ip_address` | `"string"` | computed-only | The IP address selected by Terraform to be used for the provisioner. |
| `efi_secure_boot_enabled` | `"bool"` | optional | When the boot type set in firmware is efi, this enables EFI secure boot. |
| `enable_disk_uuid` | `"bool"` | optional | Expose the UUIDs of attached virtual disks to the virtual machine, allowing access to them in the guest. |
| `enable_logging` | `"bool"` | optional | Enable logging on this virtual machine. |
| `ept_rvi_mode` | `"string"` | optional, computed/defaultable | The EPT/RVI (hardware memory virtualization) setting for this virtual machine. Can be one of automatic, on, or off. |
| `extra_config` | `["map","string"]` | optional | Extra configuration data for this virtual machine. Can be used to supply advanced parameters not normally in configuration, such as instance metadata, or configuration data for OVF images. |
| `extra_config_reboot_required` | `"bool"` | optional | Allow the virtual machine to be rebooted when a change to `extra_config` occurs. |
| `firmware` | `"string"` | optional | The firmware interface to use on the virtual machine. Can be one of bios or efi. |
| `folder` | `"string"` | optional | The name of the folder to locate the virtual machine in. |
| `force_power_off` | `"bool"` | optional | Set to true to force power-off a virtual machine if a graceful guest shutdown failed for a necessary operation. |
| `guest_id` | `"string"` | optional, computed/defaultable | The guest ID for the operating system. |
| `guest_ip_addresses` | `["list","string"]` | computed-only | The current list of IP addresses on this virtual machine. |
| `hardware_version` | `"number"` | optional, computed/defaultable | The hardware version for the virtual machine. |
| `host_system_id` | `"string"` | optional, computed/defaultable | The ID of an optional host system to pin the virtual machine to. |
| `hv_mode` | `"string"` | optional, computed/defaultable | The (non-nested) hardware virtualization setting for this virtual machine. Can be one of hvAuto, hvOn, or hvOff. |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `ide_controller_count` | `"number"` | optional | The number of IDE controllers that Terraform manages on this virtual machine. This directly affects the amount of disks you can add to the virtual machine and the maximum disk unit number. Note that lowering this value does not remove controllers. |
| `ignored_guest_ips` | `["list","string"]` | optional | List of IP addresses and CIDR networks to ignore while waiting for an IP |
| `imported` | `"bool"` | computed-only | A flag internal to Terraform that indicates that this resource was either imported or came from a earlier major version of this resource. Reset after the first post-import or post-upgrade apply. |
| `latency_sensitivity` | `"string"` | optional | Controls the scheduling delay of the virtual machine. Use a higher sensitivity for applications that require lower latency, such as VOIP, media player applications, or applications that require frequent access to mouse or keyboard devices. Can be one of low, normal, medium, or high. |
| `memory` | `"number"` | optional | The size of the virtual machine's memory, in MB. |
| `memory_hot_add_enabled` | `"bool"` | optional | Allow memory to be added to this virtual machine while it is running. |
| `memory_limit` | `"number"` | optional | The maximum amount of memory (in MB) or CPU (in MHz) that this virtual machine can consume, regardless of available resources. |
| `memory_reservation` | `"number"` | optional | The amount of memory (in MB) or CPU (in MHz) that this virtual machine is guaranteed. |
| `memory_reservation_locked_to_max` | `"bool"` | optional | If set true, memory resource reservation for this virtual machine will always be equal to the virtual machine's memory size;increases in memory size will be rejected when a corresponding reservation increase is not possible. This feature may only be enabled if it is currently possible to reserve all of the virtual machine's memory. |
| `memory_share_count` | `"number"` | optional, computed/defaultable | The amount of shares to allocate to memory for a custom share level. |
| `memory_share_level` | `"string"` | optional | The allocation level for memory resources. Can be one of high, low, normal, or custom. |
| `migrate_wait_timeout` | `"number"` | optional | The amount of time, in minutes, to wait for a vMotion operation to complete before failing. |
| `moid` | `"string"` | computed-only | The machine object ID from VMware vSphere. |
| `name` | `"string"` | required | The name of this virtual machine. |
| `nested_hv_enabled` | `"bool"` | optional | Enable nested hardware virtualization on this virtual machine, facilitating nested virtualization in the guest. |
| `num_cores_per_socket` | `"number"` | optional | The number of cores to distribute amongst the CPUs in this virtual machine. If specified, the value supplied to num_cpus must be evenly divisible by this value. |
| `num_cpus` | `"number"` | optional | The number of virtual processors to assign to this virtual machine. |
| `nvme_controller_count` | `"number"` | optional | The number of NVMe controllers that Terraform manages on this virtual machine. This directly affects the amount of disks you can add to the virtual machine and the maximum disk unit number. Note that lowering this value does not remove controllers. |
| `pci_device_id` | `["set","string"]` | optional | A list of PCI passthrough devices |
| `power_state` | `"string"` | computed-only | The power state of the virtual machine. |
| `poweron_timeout` | `"number"` | optional | The amount of time, in seconds, that we will be trying to power on a VM |
| `reboot_required` | `"bool"` | computed-only | Value internal to Terraform used to determine if a configuration set change requires a reboot. |
| `replace_trigger` | `"string"` | optional | Triggers replacement of resource whenever it changes. |
| `resource_pool_id` | `"string"` | required | The ID of a resource pool to put the virtual machine in. |
| `run_tools_scripts_after_power_on` | `"bool"` | optional | Enable the run of scripts after virtual machine power-on when VMware Tools is installed. |
| `run_tools_scripts_after_resume` | `"bool"` | optional | Enable the run of scripts after virtual machine resume when when VMware Tools is installed. |
| `run_tools_scripts_before_guest_reboot` | `"bool"` | optional | Enable the run of scripts before guest operating system reboot when VMware Tools is installed. |
| `run_tools_scripts_before_guest_shutdown` | `"bool"` | optional | Enable the run of scripts before guest operating system shutdown when VMware Tools is installed. |
| `run_tools_scripts_before_guest_standby` | `"bool"` | optional | Enable the run of scripts before guest operating system standby when VMware Tools is installed. |
| `sata_controller_count` | `"number"` | optional | The number of SATA controllers that Terraform manages on this virtual machine. This directly affects the amount of disks you can add to the virtual machine and the maximum disk unit number. Note that lowering this value does not remove controllers. |
| `scsi_bus_sharing` | `"string"` | optional | Mode for sharing the SCSI bus. The modes are physicalSharing, virtualSharing, and noSharing. |
| `scsi_controller_count` | `"number"` | optional | The number of SCSI controllers that Terraform manages on this virtual machine. This directly affects the amount of disks you can add to the virtual machine and the maximum disk unit number. Note that lowering this value does not remove controllers. |
| `scsi_type` | `"string"` | optional | The type of SCSI bus this virtual machine will have. Can be one of lsilogic, lsilogic-sas or pvscsi. |
| `shutdown_wait_timeout` | `"number"` | optional | The amount of time, in minutes, to wait for shutdown when making necessary updates to the virtual machine. |
| `storage_policy_id` | `"string"` | optional, computed/defaultable | The ID of the storage policy to assign to the virtual machine home directory. |
| `swap_placement_policy` | `"string"` | optional | The swap file placement policy for this virtual machine. Can be one of inherit, hostLocal, or vmDirectory. |
| `sync_time_with_host` | `"bool"` | optional | Enable guest clock synchronization with the host. On vSphere 7.0 U1 and above, with only this setting the clock is synchronized on startup and resume. Requires VMware Tools to be installed. |
| `sync_time_with_host_periodically` | `"bool"` | optional | Enable periodic clock synchronization with the host. Supported only on vSphere 7.0 U1 and above. On prior versions setting `sync_time_with_host` is enough for periodic synchronization. Requires VMware Tools to be installed. |
| `tags` | `["set","string"]` | optional | A list of tag IDs to apply to this object. |
| `tools_upgrade_policy` | `"string"` | optional | Set the upgrade policy for VMware Tools. Can be one of `manual` or `upgradeAtPowerCycle`. |
| `uuid` | `"string"` | computed-only | The UUID of the virtual machine. Also exposed as the ID of the resource. |
| `vapp_transport` | `["list","string"]` | computed-only | vApp transport methods supported by virtual machine. |
| `vbs_enabled` | `"bool"` | optional | Flag to specify if Virtualization-based security is enabled for this virtual machine. |
| `vmware_tools_status` | `"string"` | computed-only | The state of VMware Tools in the guest. This will determine the proper course of action for some device operations. |
| `vmx_path` | `"string"` | computed-only | The path of the virtual machine's configuration file in the VM's datastore. |
| `vvtd_enabled` | `"bool"` | optional | Flag to specify if I/O MMU virtualization, also called Intel Virtualization Technology for Directed I/O (VT-d) and AMD I/O Virtualization (AMD-Vi or IOMMU), is enabled. |
| `wait_for_guest_ip_timeout` | `"number"` | optional | The amount of time, in minutes, to wait for an available IP address on this virtual machine. A value less than 1 disables the waiter. |
| `wait_for_guest_net_routable` | `"bool"` | optional | Controls whether or not the guest network waiter waits for a routable address. When false, the waiter does not wait for a default gateway, nor are IP addresses checked against any discovered default gateways as part of its success criteria. |
| `wait_for_guest_net_timeout` | `"number"` | optional | The amount of time, in minutes, to wait for an available IP address on this virtual machine. A value less than 1 disables the waiter. |
| `cdrom` | nested block | list; min=0; max=2 | Consult provider docs for interactions |
| `cdrom.client_device` | `"bool"` | optional | Indicates whether the device should be mapped to a remote client device |
| `cdrom.datastore_id` | `"string"` | optional | The datastore ID the ISO is located on. |
| `cdrom.device_address` | `"string"` | computed-only | The internally-computed address of this device, such as scsi:0:1, denoting scsi bus #0 and device unit 1. |
| `cdrom.key` | `"number"` | computed-only | The unique device ID for this device within its virtual machine. |
| `cdrom.path` | `"string"` | optional | The path to the ISO file on the datastore. |
| `clone` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `clone.linked_clone` | `"bool"` | optional | Whether or not to create a linked clone when cloning. When this option is used, the source VM must have a single snapshot associated with it. |
| `clone.ovf_network_map` | `["map","string"]` | optional | Mapping of ovf networks to the networks to use in vSphere. |
| `clone.ovf_storage_map` | `["map","string"]` | optional | Mapping of ovf storage to the datastores to use in vSphere. |
| `clone.template_uuid` | `"string"` | required | The UUID of the source virtual machine or template. |
| `clone.timeout` | `"number"` | optional | The timeout, in minutes, to wait for the virtual machine clone to complete. |
| `clone.customization_spec` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `clone.customization_spec.id` | `"string"` | required | The unique identifier of the customization specification is its name and is unique per vCenter Server instance. |
| `clone.customization_spec.timeout` | `"number"` | optional | The amount of time, in minutes, to wait for guest OS customization to complete before returning with an error. Setting this value to 0 or a negative value skips the waiter. Default: 10. |
| `clone.customize` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `clone.customize.dns_server_list` | `["list","string"]` | optional | The list of DNS servers for a virtual network adapter with a static IP address. |
| `clone.customize.dns_suffix_list` | `["list","string"]` | optional | A list of DNS search domains to add to the DNS configuration on the virtual machine. |
| `clone.customize.ipv4_gateway` | `"string"` | optional | The IPv4 default gateway when using network_interface customization on the virtual machine. This address must be local to a static IPv4 address configured in an interface sub-resource. |
| `clone.customize.ipv6_gateway` | `"string"` | optional | The IPv6 default gateway when using network_interface customization on the virtual machine. This address must be local to a static IPv4 address configured in an interface sub-resource. |
| `clone.customize.timeout` | `"number"` | optional | The amount of time, in minutes, to wait for guest OS customization to complete before returning with an error. Setting this value to 0 or a negative value skips the waiter. Default: 10. |
| `clone.customize.windows_sysprep_text` | `"string"` | optional, sensitive | Use this option to specify a windows sysprep file directly. |
| `clone.customize.linux_options` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `clone.customize.linux_options.domain` | `"string"` | required | The domain name for this virtual machine. |
| `clone.customize.linux_options.host_name` | `"string"` | required | The hostname for this virtual machine. |
| `clone.customize.linux_options.hw_clock_utc` | `"bool"` | optional | Specifies whether or not the hardware clock should be in UTC or not. |
| `clone.customize.linux_options.script_text` | `"string"` | optional, sensitive | The customization script to run before and or after guest customization |
| `clone.customize.linux_options.time_zone` | `"string"` | optional | Customize the time zone on the VM. This should be a time zone-style entry, like America/Los_Angeles. |
| `clone.customize.network_interface` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `clone.customize.network_interface.dns_domain` | `"string"` | optional | A DNS search domain to add to the DNS configuration on the virtual machine. |
| `clone.customize.network_interface.dns_server_list` | `["list","string"]` | optional | Network-interface specific DNS settings for Windows operating systems. Ignored on Linux. |
| `clone.customize.network_interface.ipv4_address` | `"string"` | optional | The IPv4 address assigned to this network adapter. If left blank, DHCP is used. |
| `clone.customize.network_interface.ipv4_netmask` | `"number"` | optional | The IPv4 CIDR netmask for the supplied IP address. Ignored if DHCP is selected. |
| `clone.customize.network_interface.ipv6_address` | `"string"` | optional | The IPv6 address assigned to this network adapter. If left blank, default auto-configuration is used. |
| `clone.customize.network_interface.ipv6_netmask` | `"number"` | optional | The IPv6 CIDR netmask for the supplied IP address. Ignored if auto-configuration is selected. |
| `clone.customize.windows_options` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `clone.customize.windows_options.admin_password` | `"string"` | optional, sensitive | The new administrator password for this virtual machine. |
| `clone.customize.windows_options.auto_logon` | `"bool"` | optional | Specifies whether or not the VM automatically logs on as Administrator. |
| `clone.customize.windows_options.auto_logon_count` | `"number"` | optional | Specifies how many times the VM should auto-logon the Administrator account when auto_logon is true. |
| `clone.customize.windows_options.computer_name` | `"string"` | required | The host name for this virtual machine. |
| `clone.customize.windows_options.domain_admin_password` | `"string"` | optional, sensitive | The password of the domain administrator used to join this virtual machine to the domain. |
| `clone.customize.windows_options.domain_admin_user` | `"string"` | optional | The user account of the domain administrator used to join this virtual machine to the domain. |
| `clone.customize.windows_options.domain_ou` | `"string"` | optional | The MachineObjectOU which specifies the full LDAP path name of the OU to which the virtual machine belongs. |
| `clone.customize.windows_options.full_name` | `"string"` | optional | The full name of the user of this virtual machine. |
| `clone.customize.windows_options.join_domain` | `"string"` | optional | The domain that the virtual machine should join. |
| `clone.customize.windows_options.organization_name` | `"string"` | optional | The organization name this virtual machine is being installed for. |
| `clone.customize.windows_options.product_key` | `"string"` | optional, sensitive | The product key for this virtual machine. |
| `clone.customize.windows_options.run_once_command_list` | `["list","string"]` | optional | A list of commands to run at first user logon, after guest customization. |
| `clone.customize.windows_options.time_zone` | `"number"` | optional | The new time zone for the virtual machine. This is a sysprep-dictated timezone code. |
| `clone.customize.windows_options.workgroup` | `"string"` | optional | The workgroup for this virtual machine if not joining a domain. |
| `disk` | nested block | list; min=0; max=60 | Consult provider docs for interactions |
| `disk.attach` | `"bool"` | optional | If this is true, the disk is attached instead of created. Implies keep_on_remove. |
| `disk.controller_type` | `"string"` | optional | The type of controller the disk should be connected to. Must be 'scsi', 'sata', 'nvme', or 'ide'. |
| `disk.datastore_id` | `"string"` | optional, computed/defaultable | The datastore ID for this virtual disk, if different than the virtual machine. |
| `disk.device_address` | `"string"` | computed-only | The internally-computed address of this device, such as scsi:0:1, denoting scsi bus #0 and device unit 1. |
| `disk.disk_mode` | `"string"` | optional | The mode of this this virtual disk for purposes of writes and snapshotting. Can be one of append, independent_nonpersistent, independent_persistent, nonpersistent, persistent, or undoable. |
| `disk.disk_sharing` | `"string"` | optional | The sharing mode of this virtual disk. Can be one of sharingMultiWriter or sharingNone. |
| `disk.eagerly_scrub` | `"bool"` | optional | The virtual disk file zeroing policy when thin_provision is not true. The default is false, which lazily-zeros the disk, speeding up thick-provisioned disk creation time. |
| `disk.io_limit` | `"number"` | optional | The upper limit of IOPS that this disk can use. |
| `disk.io_reservation` | `"number"` | optional | The I/O guarantee that this disk has, in IOPS. |
| `disk.io_share_count` | `"number"` | optional | The share count for this disk when the share level is custom. |
| `disk.io_share_level` | `"string"` | optional | The share allocation level for this disk. Can be one of low, normal, high, or custom. |
| `disk.keep_on_remove` | `"bool"` | optional | Set to true to keep the underlying VMDK file when removing this virtual disk from configuration. |
| `disk.key` | `"number"` | computed-only | The unique device ID for this device within its virtual machine. |
| `disk.label` | `"string"` | required | A unique label for this disk. |
| `disk.path` | `"string"` | optional, computed/defaultable | The full path of the virtual disk. This can only be provided if attach is set to true, otherwise it is a read-only value. |
| `disk.size` | `"number"` | optional | The size of the disk, in GB. |
| `disk.storage_policy_id` | `"string"` | optional, computed/defaultable | The ID of the storage policy to assign to the virtual disk in VM. |
| `disk.thin_provisioned` | `"bool"` | optional | If true, this disk is thin provisioned, with space for the file being allocated on an as-needed basis. |
| `disk.unit_number` | `"number"` | optional | The unique device number for this disk. This number determines where on the SCSI bus this device will be attached. |
| `disk.uuid` | `"string"` | computed-only | The UUID of the virtual disk. |
| `disk.write_through` | `"bool"` | optional | If true, writes for this disk are sent directly to the filesystem immediately instead of being buffered. |
| `network_interface` | nested block | list; min=0; max=20 | Consult provider docs for interactions |
| `network_interface.adapter_type` | `"string"` | optional | The controller type. Can be one of e1000, e1000e, sriov, vmxnet3, or vrdma. |
| `network_interface.bandwidth_limit` | `"number"` | optional | The upper bandwidth limit of this network interface, in Mbits/sec. |
| `network_interface.bandwidth_reservation` | `"number"` | optional | The bandwidth reservation of this network interface, in Mbits/sec. |
| `network_interface.bandwidth_share_count` | `"number"` | optional, computed/defaultable | The share count for this network interface when the share level is custom. |
| `network_interface.bandwidth_share_level` | `"string"` | optional | The bandwidth share allocation level for this interface. Can be one of low, normal, high, or custom. |
| `network_interface.device_address` | `"string"` | computed-only | The internally-computed address of this device, such as scsi:0:1, denoting scsi bus #0 and device unit 1. |
| `network_interface.key` | `"number"` | computed-only | The unique device ID for this device within its virtual machine. |
| `network_interface.mac_address` | `"string"` | optional, computed/defaultable | The MAC address of this network interface. Can only be manually set if use_static_mac is true. |
| `network_interface.network_id` | `"string"` | required | The ID of the network to connect this network interface to. |
| `network_interface.ovf_mapping` | `"string"` | optional | Mapping of network interface to OVF network. |
| `network_interface.physical_function` | `"string"` | optional | The ID of the Physical SR-IOV NIC to attach to, e.g. '0000:d8:00.0' |
| `network_interface.use_static_mac` | `"bool"` | optional | If true, the mac_address field is treated as a static MAC address and set accordingly. |
| `ovf_deploy` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `ovf_deploy.allow_unverified_ssl_cert` | `"bool"` | optional | Allow unverified ssl certificates while deploying ovf/ova from url. |
| `ovf_deploy.deployment_option` | `"string"` | optional | The Deployment option to be chosen. If empty, the default option is used. |
| `ovf_deploy.disk_provisioning` | `"string"` | optional | An optional disk provisioning. If set, all the disks in the deployed ovf will have the same specified disk type (e.g., thin provisioned). |
| `ovf_deploy.enable_hidden_properties` | `"bool"` | optional | Allow properties with ovf:userConfigurable=false to be set. |
| `ovf_deploy.ip_allocation_policy` | `"string"` | optional | The IP allocation policy. |
| `ovf_deploy.ip_protocol` | `"string"` | optional | The IP protocol. |
| `ovf_deploy.local_ovf_path` | `"string"` | optional | The absolute path to the ovf/ova file in the local system. |
| `ovf_deploy.ovf_network_map` | `["map","string"]` | optional | The mapping of name of network identifiers from the ovf descriptor to network UUID in the VI infrastructure. |
| `ovf_deploy.remote_ovf_url` | `"string"` | optional | URL to the remote ovf/ova file to be deployed. |
| `vapp` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `vapp.properties` | `["map","string"]` | optional | A map of customizable vApp properties and their values. Allows customization of VMs cloned from OVF templates which have customizable vApp properties. |
| `vtpm` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `vtpm.version` | `"string"` | optional | The version of the TPM device. Default is 2.0. |
