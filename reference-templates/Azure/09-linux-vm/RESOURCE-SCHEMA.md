# azurerm_linux_virtual_machine: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `admin_password` | `"string"` | optional, sensitive | See provider docs |
| `admin_username` | `"string"` | optional | See provider docs |
| `allow_extension_operations` | `"bool"` | optional, computed/defaultable | See provider docs |
| `availability_set_id` | `"string"` | optional | See provider docs |
| `bypass_platform_safety_checks_on_user_schedule_enabled` | `"bool"` | optional | See provider docs |
| `capacity_reservation_group_id` | `"string"` | optional | See provider docs |
| `computer_name` | `"string"` | optional, computed/defaultable | See provider docs |
| `custom_data` | `"string"` | optional, sensitive | See provider docs |
| `dedicated_host_group_id` | `"string"` | optional | See provider docs |
| `dedicated_host_id` | `"string"` | optional | See provider docs |
| `disable_password_authentication` | `"bool"` | optional, computed/defaultable | See provider docs |
| `disk_controller_type` | `"string"` | optional, computed/defaultable | See provider docs |
| `edge_zone` | `"string"` | optional | See provider docs |
| `encryption_at_host_enabled` | `"bool"` | optional | See provider docs |
| `eviction_policy` | `"string"` | optional | See provider docs |
| `extensions_time_budget` | `"string"` | optional | See provider docs |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `license_type` | `"string"` | optional | See provider docs |
| `location` | `"string"` | required | See provider docs |
| `max_bid_price` | `"number"` | optional | See provider docs |
| `name` | `"string"` | required | See provider docs |
| `network_interface_ids` | `["list","string"]` | required | See provider docs |
| `os_managed_disk_id` | `"string"` | optional, computed/defaultable | See provider docs |
| `patch_assessment_mode` | `"string"` | optional, computed/defaultable | See provider docs |
| `patch_mode` | `"string"` | optional, computed/defaultable | See provider docs |
| `platform_fault_domain` | `"number"` | optional | See provider docs |
| `priority` | `"string"` | optional | See provider docs |
| `private_ip_address` | `"string"` | computed-only | See provider docs |
| `private_ip_addresses` | `["list","string"]` | computed-only | See provider docs |
| `provision_vm_agent` | `"bool"` | optional, computed/defaultable | See provider docs |
| `proximity_placement_group_id` | `"string"` | optional | See provider docs |
| `public_ip_address` | `"string"` | computed-only | See provider docs |
| `public_ip_addresses` | `["list","string"]` | computed-only | See provider docs |
| `reboot_setting` | `"string"` | optional | See provider docs |
| `resource_group_name` | `"string"` | required | See provider docs |
| `secure_boot_enabled` | `"bool"` | optional | See provider docs |
| `size` | `"string"` | required | See provider docs |
| `source_image_id` | `"string"` | optional | See provider docs |
| `tags` | `["map","string"]` | optional | See provider docs |
| `user_data` | `"string"` | optional | See provider docs |
| `virtual_machine_id` | `"string"` | computed-only | See provider docs |
| `virtual_machine_scale_set_id` | `"string"` | optional | See provider docs |
| `vm_agent_platform_updates_enabled` | `"bool"` | optional, computed/defaultable, deprecated | See provider docs |
| `vtpm_enabled` | `"bool"` | optional | See provider docs |
| `zone` | `"string"` | optional | See provider docs |
| `additional_capabilities` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `additional_capabilities.hibernation_enabled` | `"bool"` | optional | See provider docs |
| `additional_capabilities.ultra_ssd_enabled` | `"bool"` | optional | See provider docs |
| `admin_ssh_key` | nested block | set; min=0; max=unspecified | Consult provider docs for interactions |
| `admin_ssh_key.public_key` | `"string"` | required | See provider docs |
| `admin_ssh_key.username` | `"string"` | required | See provider docs |
| `boot_diagnostics` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `boot_diagnostics.storage_account_uri` | `"string"` | optional | See provider docs |
| `gallery_application` | nested block | list; min=0; max=100 | Consult provider docs for interactions |
| `gallery_application.automatic_upgrade_enabled` | `"bool"` | optional | See provider docs |
| `gallery_application.configuration_blob_uri` | `"string"` | optional | See provider docs |
| `gallery_application.order` | `"number"` | optional | See provider docs |
| `gallery_application.tag` | `"string"` | optional | See provider docs |
| `gallery_application.treat_failure_as_deployment_failure_enabled` | `"bool"` | optional | See provider docs |
| `gallery_application.version_id` | `"string"` | required | See provider docs |
| `identity` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `identity.identity_ids` | `["set","string"]` | optional | See provider docs |
| `identity.principal_id` | `"string"` | computed-only | See provider docs |
| `identity.tenant_id` | `"string"` | computed-only | See provider docs |
| `identity.type` | `"string"` | required | See provider docs |
| `os_disk` | nested block | list; min=1; max=1 | Consult provider docs for interactions |
| `os_disk.caching` | `"string"` | required | See provider docs |
| `os_disk.disk_encryption_set_id` | `"string"` | optional | See provider docs |
| `os_disk.disk_size_gb` | `"number"` | optional, computed/defaultable | See provider docs |
| `os_disk.id` | `"string"` | computed-only | See provider docs |
| `os_disk.name` | `"string"` | optional, computed/defaultable | See provider docs |
| `os_disk.secure_vm_disk_encryption_set_id` | `"string"` | optional | See provider docs |
| `os_disk.security_encryption_type` | `"string"` | optional | See provider docs |
| `os_disk.storage_account_type` | `"string"` | optional, computed/defaultable | See provider docs |
| `os_disk.write_accelerator_enabled` | `"bool"` | optional | See provider docs |
| `os_disk.diff_disk_settings` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `os_disk.diff_disk_settings.option` | `"string"` | required | See provider docs |
| `os_disk.diff_disk_settings.placement` | `"string"` | optional | See provider docs |
| `os_image_notification` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `os_image_notification.timeout` | `"string"` | optional | See provider docs |
| `plan` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `plan.name` | `"string"` | required | See provider docs |
| `plan.product` | `"string"` | required | See provider docs |
| `plan.publisher` | `"string"` | required | See provider docs |
| `secret` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `secret.key_vault_id` | `"string"` | required | See provider docs |
| `secret.certificate` | nested block | set; min=1; max=unspecified | Consult provider docs for interactions |
| `secret.certificate.url` | `"string"` | required | See provider docs |
| `source_image_reference` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `source_image_reference.offer` | `"string"` | required | See provider docs |
| `source_image_reference.publisher` | `"string"` | required | See provider docs |
| `source_image_reference.sku` | `"string"` | required | See provider docs |
| `source_image_reference.version` | `"string"` | required | See provider docs |
| `termination_notification` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `termination_notification.enabled` | `"bool"` | required | See provider docs |
| `termination_notification.timeout` | `"string"` | optional | See provider docs |
| `timeouts` | nested block | single; min=0; max=unspecified | Consult provider docs for interactions |
| `timeouts.create` | `"string"` | optional | See provider docs |
| `timeouts.delete` | `"string"` | optional | See provider docs |
| `timeouts.read` | `"string"` | optional | See provider docs |
| `timeouts.update` | `"string"` | optional | See provider docs |
