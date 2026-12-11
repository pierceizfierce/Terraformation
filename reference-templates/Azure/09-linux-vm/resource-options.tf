# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# admin_password: "string" â€” optional, sensitive.
# admin_username: "string" â€” optional.
# allow_extension_operations: "bool" â€” optional, computed/defaultable.
# availability_set_id: "string" â€” optional.
# bypass_platform_safety_checks_on_user_schedule_enabled: "bool" â€” optional.
# capacity_reservation_group_id: "string" â€” optional.
# computer_name: "string" â€” optional, computed/defaultable.
# custom_data: "string" â€” optional, sensitive.
# dedicated_host_group_id: "string" â€” optional.
# dedicated_host_id: "string" â€” optional.
# disable_password_authentication: "bool" â€” optional, computed/defaultable.
# disk_controller_type: "string" â€” optional, computed/defaultable.
# edge_zone: "string" â€” optional.
# encryption_at_host_enabled: "bool" â€” optional.
# eviction_policy: "string" â€” optional.
# extensions_time_budget: "string" â€” optional.
# id: "string" â€” optional, computed/defaultable.
# license_type: "string" â€” optional.
# location: "string" â€” required.
# max_bid_price: "number" â€” optional.
# name: "string" â€” required.
# network_interface_ids: ["list","string"] â€” required.
# os_managed_disk_id: "string" â€” optional, computed/defaultable.
# patch_assessment_mode: "string" â€” optional, computed/defaultable.
# patch_mode: "string" â€” optional, computed/defaultable.
# platform_fault_domain: "number" â€” optional.
# priority: "string" â€” optional.
# private_ip_address: "string" â€” computed-only.
# private_ip_addresses: ["list","string"] â€” computed-only.
# provision_vm_agent: "bool" â€” optional, computed/defaultable.
# proximity_placement_group_id: "string" â€” optional.
# public_ip_address: "string" â€” computed-only.
# public_ip_addresses: ["list","string"] â€” computed-only.
# reboot_setting: "string" â€” optional.
# resource_group_name: "string" â€” required.
# secure_boot_enabled: "bool" â€” optional.
# size: "string" â€” required.
# source_image_id: "string" â€” optional.
# tags: ["map","string"] â€” optional.
# user_data: "string" â€” optional.
# virtual_machine_id: "string" â€” computed-only.
# virtual_machine_scale_set_id: "string" â€” optional.
# vm_agent_platform_updates_enabled: "bool" â€” optional, computed/defaultable, deprecated.
# vtpm_enabled: "bool" â€” optional.
# zone: "string" â€” optional.
# additional_capabilities { ... } â€” nested block (list; min=0; max=1)
# additional_capabilities.hibernation_enabled: "bool" â€” optional.
# additional_capabilities.ultra_ssd_enabled: "bool" â€” optional.
# admin_ssh_key { ... } â€” nested block (set; min=0; max=unspecified)
# admin_ssh_key.public_key: "string" â€” required.
# admin_ssh_key.username: "string" â€” required.
# boot_diagnostics { ... } â€” nested block (list; min=0; max=1)
# boot_diagnostics.storage_account_uri: "string" â€” optional.
# gallery_application { ... } â€” nested block (list; min=0; max=100)
# gallery_application.automatic_upgrade_enabled: "bool" â€” optional.
# gallery_application.configuration_blob_uri: "string" â€” optional.
# gallery_application.order: "number" â€” optional.
# gallery_application.tag: "string" â€” optional.
# gallery_application.treat_failure_as_deployment_failure_enabled: "bool" â€” optional.
# gallery_application.version_id: "string" â€” required.
# identity { ... } â€” nested block (list; min=0; max=1)
# identity.identity_ids: ["set","string"] â€” optional.
# identity.principal_id: "string" â€” computed-only.
# identity.tenant_id: "string" â€” computed-only.
# identity.type: "string" â€” required.
# os_disk { ... } â€” nested block (list; min=1; max=1)
# os_disk.caching: "string" â€” required.
# os_disk.disk_encryption_set_id: "string" â€” optional.
# os_disk.disk_size_gb: "number" â€” optional, computed/defaultable.
# os_disk.id: "string" â€” computed-only.
# os_disk.name: "string" â€” optional, computed/defaultable.
# os_disk.secure_vm_disk_encryption_set_id: "string" â€” optional.
# os_disk.security_encryption_type: "string" â€” optional.
# os_disk.storage_account_type: "string" â€” optional, computed/defaultable.
# os_disk.write_accelerator_enabled: "bool" â€” optional.
# os_disk.diff_disk_settings { ... } â€” nested block (list; min=0; max=1)
# os_disk.diff_disk_settings.option: "string" â€” required.
# os_disk.diff_disk_settings.placement: "string" â€” optional.
# os_image_notification { ... } â€” nested block (list; min=0; max=1)
# os_image_notification.timeout: "string" â€” optional.
# plan { ... } â€” nested block (list; min=0; max=1)
# plan.name: "string" â€” required.
# plan.product: "string" â€” required.
# plan.publisher: "string" â€” required.
# secret { ... } â€” nested block (list; min=0; max=unspecified)
# secret.key_vault_id: "string" â€” required.
# secret.certificate { ... } â€” nested block (set; min=1; max=unspecified)
# secret.certificate.url: "string" â€” required.
# source_image_reference { ... } â€” nested block (list; min=0; max=1)
# source_image_reference.offer: "string" â€” required.
# source_image_reference.publisher: "string" â€” required.
# source_image_reference.sku: "string" â€” required.
# source_image_reference.version: "string" â€” required.
# termination_notification { ... } â€” nested block (list; min=0; max=1)
# termination_notification.enabled: "bool" â€” required.
# termination_notification.timeout: "string" â€” optional.
# timeouts { ... } â€” nested block (single; min=0; max=unspecified)
# timeouts.create: "string" â€” optional.
# timeouts.delete: "string" â€” optional.
# timeouts.read: "string" â€” optional.
# timeouts.update: "string" â€” optional.
