# aws_instance: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `ami` | `"string"` | optional, computed/defaultable | See provider docs |
| `arn` | `"string"` | computed-only | See provider docs |
| `associate_public_ip_address` | `"bool"` | optional, computed/defaultable | See provider docs |
| `availability_zone` | `"string"` | optional, computed/defaultable | See provider docs |
| `cpu_core_count` | `"number"` | optional, computed/defaultable, deprecated | See provider docs |
| `cpu_threads_per_core` | `"number"` | optional, computed/defaultable, deprecated | See provider docs |
| `disable_api_stop` | `"bool"` | optional, computed/defaultable | See provider docs |
| `disable_api_termination` | `"bool"` | optional, computed/defaultable | See provider docs |
| `ebs_optimized` | `"bool"` | optional, computed/defaultable | See provider docs |
| `enable_primary_ipv6` | `"bool"` | optional, computed/defaultable | See provider docs |
| `get_password_data` | `"bool"` | optional | See provider docs |
| `hibernation` | `"bool"` | optional | See provider docs |
| `host_id` | `"string"` | optional, computed/defaultable | See provider docs |
| `host_resource_group_arn` | `"string"` | optional, computed/defaultable | See provider docs |
| `iam_instance_profile` | `"string"` | optional, computed/defaultable | See provider docs |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `instance_initiated_shutdown_behavior` | `"string"` | optional, computed/defaultable | See provider docs |
| `instance_lifecycle` | `"string"` | computed-only | See provider docs |
| `instance_state` | `"string"` | computed-only | See provider docs |
| `instance_type` | `"string"` | optional, computed/defaultable | See provider docs |
| `ipv6_address_count` | `"number"` | optional, computed/defaultable | See provider docs |
| `ipv6_addresses` | `["list","string"]` | optional, computed/defaultable | See provider docs |
| `key_name` | `"string"` | optional, computed/defaultable | See provider docs |
| `monitoring` | `"bool"` | optional, computed/defaultable | See provider docs |
| `outpost_arn` | `"string"` | computed-only | See provider docs |
| `password_data` | `"string"` | computed-only | See provider docs |
| `placement_group` | `"string"` | optional, computed/defaultable | See provider docs |
| `placement_partition_number` | `"number"` | optional, computed/defaultable | See provider docs |
| `primary_network_interface_id` | `"string"` | computed-only | See provider docs |
| `private_dns` | `"string"` | computed-only | See provider docs |
| `private_ip` | `"string"` | optional, computed/defaultable | See provider docs |
| `public_dns` | `"string"` | computed-only | See provider docs |
| `public_ip` | `"string"` | computed-only | See provider docs |
| `secondary_private_ips` | `["set","string"]` | optional, computed/defaultable | See provider docs |
| `security_groups` | `["set","string"]` | optional, computed/defaultable | See provider docs |
| `source_dest_check` | `"bool"` | optional | See provider docs |
| `spot_instance_request_id` | `"string"` | computed-only | See provider docs |
| `subnet_id` | `"string"` | optional, computed/defaultable | See provider docs |
| `tags` | `["map","string"]` | optional | See provider docs |
| `tags_all` | `["map","string"]` | optional, computed/defaultable | See provider docs |
| `tenancy` | `"string"` | optional, computed/defaultable | See provider docs |
| `user_data` | `"string"` | optional, computed/defaultable | See provider docs |
| `user_data_base64` | `"string"` | optional, computed/defaultable | See provider docs |
| `user_data_replace_on_change` | `"bool"` | optional | See provider docs |
| `volume_tags` | `["map","string"]` | optional | See provider docs |
| `vpc_security_group_ids` | `["set","string"]` | optional, computed/defaultable | See provider docs |
| `capacity_reservation_specification` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `capacity_reservation_specification.capacity_reservation_preference` | `"string"` | optional | See provider docs |
| `capacity_reservation_specification.capacity_reservation_target` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `capacity_reservation_specification.capacity_reservation_target.capacity_reservation_id` | `"string"` | optional | See provider docs |
| `capacity_reservation_specification.capacity_reservation_target.capacity_reservation_resource_group_arn` | `"string"` | optional | See provider docs |
| `cpu_options` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `cpu_options.amd_sev_snp` | `"string"` | optional, computed/defaultable | See provider docs |
| `cpu_options.core_count` | `"number"` | optional, computed/defaultable | See provider docs |
| `cpu_options.threads_per_core` | `"number"` | optional, computed/defaultable | See provider docs |
| `credit_specification` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `credit_specification.cpu_credits` | `"string"` | optional | See provider docs |
| `ebs_block_device` | nested block | set; min=0; max=unspecified | Consult provider docs for interactions |
| `ebs_block_device.delete_on_termination` | `"bool"` | optional | See provider docs |
| `ebs_block_device.device_name` | `"string"` | required | See provider docs |
| `ebs_block_device.encrypted` | `"bool"` | optional, computed/defaultable | See provider docs |
| `ebs_block_device.iops` | `"number"` | optional, computed/defaultable | See provider docs |
| `ebs_block_device.kms_key_id` | `"string"` | optional, computed/defaultable | See provider docs |
| `ebs_block_device.snapshot_id` | `"string"` | optional, computed/defaultable | See provider docs |
| `ebs_block_device.tags` | `["map","string"]` | optional | See provider docs |
| `ebs_block_device.tags_all` | `["map","string"]` | optional, computed/defaultable | See provider docs |
| `ebs_block_device.throughput` | `"number"` | optional, computed/defaultable | See provider docs |
| `ebs_block_device.volume_id` | `"string"` | computed-only | See provider docs |
| `ebs_block_device.volume_size` | `"number"` | optional, computed/defaultable | See provider docs |
| `ebs_block_device.volume_type` | `"string"` | optional, computed/defaultable | See provider docs |
| `enclave_options` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `enclave_options.enabled` | `"bool"` | optional, computed/defaultable | See provider docs |
| `ephemeral_block_device` | nested block | set; min=0; max=unspecified | Consult provider docs for interactions |
| `ephemeral_block_device.device_name` | `"string"` | required | See provider docs |
| `ephemeral_block_device.no_device` | `"bool"` | optional | See provider docs |
| `ephemeral_block_device.virtual_name` | `"string"` | optional | See provider docs |
| `instance_market_options` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `instance_market_options.market_type` | `"string"` | optional, computed/defaultable | See provider docs |
| `instance_market_options.spot_options` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `instance_market_options.spot_options.instance_interruption_behavior` | `"string"` | optional, computed/defaultable | See provider docs |
| `instance_market_options.spot_options.max_price` | `"string"` | optional, computed/defaultable | See provider docs |
| `instance_market_options.spot_options.spot_instance_type` | `"string"` | optional, computed/defaultable | See provider docs |
| `instance_market_options.spot_options.valid_until` | `"string"` | optional, computed/defaultable | See provider docs |
| `launch_template` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `launch_template.id` | `"string"` | optional, computed/defaultable | See provider docs |
| `launch_template.name` | `"string"` | optional, computed/defaultable | See provider docs |
| `launch_template.version` | `"string"` | optional | See provider docs |
| `maintenance_options` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `maintenance_options.auto_recovery` | `"string"` | optional, computed/defaultable | See provider docs |
| `metadata_options` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `metadata_options.http_endpoint` | `"string"` | optional | See provider docs |
| `metadata_options.http_protocol_ipv6` | `"string"` | optional | See provider docs |
| `metadata_options.http_put_response_hop_limit` | `"number"` | optional, computed/defaultable | See provider docs |
| `metadata_options.http_tokens` | `"string"` | optional, computed/defaultable | See provider docs |
| `metadata_options.instance_metadata_tags` | `"string"` | optional, computed/defaultable | See provider docs |
| `network_interface` | nested block | set; min=0; max=unspecified | Consult provider docs for interactions |
| `network_interface.delete_on_termination` | `"bool"` | optional | See provider docs |
| `network_interface.device_index` | `"number"` | required | See provider docs |
| `network_interface.network_card_index` | `"number"` | optional | See provider docs |
| `network_interface.network_interface_id` | `"string"` | required | See provider docs |
| `private_dns_name_options` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `private_dns_name_options.enable_resource_name_dns_a_record` | `"bool"` | optional, computed/defaultable | See provider docs |
| `private_dns_name_options.enable_resource_name_dns_aaaa_record` | `"bool"` | optional, computed/defaultable | See provider docs |
| `private_dns_name_options.hostname_type` | `"string"` | optional, computed/defaultable | See provider docs |
| `root_block_device` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `root_block_device.delete_on_termination` | `"bool"` | optional | See provider docs |
| `root_block_device.device_name` | `"string"` | computed-only | See provider docs |
| `root_block_device.encrypted` | `"bool"` | optional, computed/defaultable | See provider docs |
| `root_block_device.iops` | `"number"` | optional, computed/defaultable | See provider docs |
| `root_block_device.kms_key_id` | `"string"` | optional, computed/defaultable | See provider docs |
| `root_block_device.tags` | `["map","string"]` | optional | See provider docs |
| `root_block_device.tags_all` | `["map","string"]` | optional, computed/defaultable | See provider docs |
| `root_block_device.throughput` | `"number"` | optional, computed/defaultable | See provider docs |
| `root_block_device.volume_id` | `"string"` | computed-only | See provider docs |
| `root_block_device.volume_size` | `"number"` | optional, computed/defaultable | See provider docs |
| `root_block_device.volume_type` | `"string"` | optional, computed/defaultable | See provider docs |
| `timeouts` | nested block | single; min=0; max=unspecified | Consult provider docs for interactions |
| `timeouts.create` | `"string"` | optional | See provider docs |
| `timeouts.delete` | `"string"` | optional | See provider docs |
| `timeouts.read` | `"string"` | optional | See provider docs |
| `timeouts.update` | `"string"` | optional | See provider docs |
