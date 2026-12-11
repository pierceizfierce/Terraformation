# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# ami: "string" â€” optional, computed/defaultable.
# arn: "string" â€” computed-only.
# associate_public_ip_address: "bool" â€” optional, computed/defaultable.
# availability_zone: "string" â€” optional, computed/defaultable.
# cpu_core_count: "number" â€” optional, computed/defaultable, deprecated.
# cpu_threads_per_core: "number" â€” optional, computed/defaultable, deprecated.
# disable_api_stop: "bool" â€” optional, computed/defaultable.
# disable_api_termination: "bool" â€” optional, computed/defaultable.
# ebs_optimized: "bool" â€” optional, computed/defaultable.
# enable_primary_ipv6: "bool" â€” optional, computed/defaultable.
# get_password_data: "bool" â€” optional.
# hibernation: "bool" â€” optional.
# host_id: "string" â€” optional, computed/defaultable.
# host_resource_group_arn: "string" â€” optional, computed/defaultable.
# iam_instance_profile: "string" â€” optional, computed/defaultable.
# id: "string" â€” optional, computed/defaultable.
# instance_initiated_shutdown_behavior: "string" â€” optional, computed/defaultable.
# instance_lifecycle: "string" â€” computed-only.
# instance_state: "string" â€” computed-only.
# instance_type: "string" â€” optional, computed/defaultable.
# ipv6_address_count: "number" â€” optional, computed/defaultable.
# ipv6_addresses: ["list","string"] â€” optional, computed/defaultable.
# key_name: "string" â€” optional, computed/defaultable.
# monitoring: "bool" â€” optional, computed/defaultable.
# outpost_arn: "string" â€” computed-only.
# password_data: "string" â€” computed-only.
# placement_group: "string" â€” optional, computed/defaultable.
# placement_partition_number: "number" â€” optional, computed/defaultable.
# primary_network_interface_id: "string" â€” computed-only.
# private_dns: "string" â€” computed-only.
# private_ip: "string" â€” optional, computed/defaultable.
# public_dns: "string" â€” computed-only.
# public_ip: "string" â€” computed-only.
# secondary_private_ips: ["set","string"] â€” optional, computed/defaultable.
# security_groups: ["set","string"] â€” optional, computed/defaultable.
# source_dest_check: "bool" â€” optional.
# spot_instance_request_id: "string" â€” computed-only.
# subnet_id: "string" â€” optional, computed/defaultable.
# tags: ["map","string"] â€” optional.
# tags_all: ["map","string"] â€” optional, computed/defaultable.
# tenancy: "string" â€” optional, computed/defaultable.
# user_data: "string" â€” optional, computed/defaultable.
# user_data_base64: "string" â€” optional, computed/defaultable.
# user_data_replace_on_change: "bool" â€” optional.
# volume_tags: ["map","string"] â€” optional.
# vpc_security_group_ids: ["set","string"] â€” optional, computed/defaultable.
# capacity_reservation_specification { ... } â€” nested block (list; min=0; max=1)
# capacity_reservation_specification.capacity_reservation_preference: "string" â€” optional.
# capacity_reservation_specification.capacity_reservation_target { ... } â€” nested block (list; min=0; max=1)
# capacity_reservation_specification.capacity_reservation_target.capacity_reservation_id: "string" â€” optional.
# capacity_reservation_specification.capacity_reservation_target.capacity_reservation_resource_group_arn: "string" â€” optional.
# cpu_options { ... } â€” nested block (list; min=0; max=1)
# cpu_options.amd_sev_snp: "string" â€” optional, computed/defaultable.
# cpu_options.core_count: "number" â€” optional, computed/defaultable.
# cpu_options.threads_per_core: "number" â€” optional, computed/defaultable.
# credit_specification { ... } â€” nested block (list; min=0; max=1)
# credit_specification.cpu_credits: "string" â€” optional.
# ebs_block_device { ... } â€” nested block (set; min=0; max=unspecified)
# ebs_block_device.delete_on_termination: "bool" â€” optional.
# ebs_block_device.device_name: "string" â€” required.
# ebs_block_device.encrypted: "bool" â€” optional, computed/defaultable.
# ebs_block_device.iops: "number" â€” optional, computed/defaultable.
# ebs_block_device.kms_key_id: "string" â€” optional, computed/defaultable.
# ebs_block_device.snapshot_id: "string" â€” optional, computed/defaultable.
# ebs_block_device.tags: ["map","string"] â€” optional.
# ebs_block_device.tags_all: ["map","string"] â€” optional, computed/defaultable.
# ebs_block_device.throughput: "number" â€” optional, computed/defaultable.
# ebs_block_device.volume_id: "string" â€” computed-only.
# ebs_block_device.volume_size: "number" â€” optional, computed/defaultable.
# ebs_block_device.volume_type: "string" â€” optional, computed/defaultable.
# enclave_options { ... } â€” nested block (list; min=0; max=1)
# enclave_options.enabled: "bool" â€” optional, computed/defaultable.
# ephemeral_block_device { ... } â€” nested block (set; min=0; max=unspecified)
# ephemeral_block_device.device_name: "string" â€” required.
# ephemeral_block_device.no_device: "bool" â€” optional.
# ephemeral_block_device.virtual_name: "string" â€” optional.
# instance_market_options { ... } â€” nested block (list; min=0; max=1)
# instance_market_options.market_type: "string" â€” optional, computed/defaultable.
# instance_market_options.spot_options { ... } â€” nested block (list; min=0; max=1)
# instance_market_options.spot_options.instance_interruption_behavior: "string" â€” optional, computed/defaultable.
# instance_market_options.spot_options.max_price: "string" â€” optional, computed/defaultable.
# instance_market_options.spot_options.spot_instance_type: "string" â€” optional, computed/defaultable.
# instance_market_options.spot_options.valid_until: "string" â€” optional, computed/defaultable.
# launch_template { ... } â€” nested block (list; min=0; max=1)
# launch_template.id: "string" â€” optional, computed/defaultable.
# launch_template.name: "string" â€” optional, computed/defaultable.
# launch_template.version: "string" â€” optional.
# maintenance_options { ... } â€” nested block (list; min=0; max=1)
# maintenance_options.auto_recovery: "string" â€” optional, computed/defaultable.
# metadata_options { ... } â€” nested block (list; min=0; max=1)
# metadata_options.http_endpoint: "string" â€” optional.
# metadata_options.http_protocol_ipv6: "string" â€” optional.
# metadata_options.http_put_response_hop_limit: "number" â€” optional, computed/defaultable.
# metadata_options.http_tokens: "string" â€” optional, computed/defaultable.
# metadata_options.instance_metadata_tags: "string" â€” optional, computed/defaultable.
# network_interface { ... } â€” nested block (set; min=0; max=unspecified)
# network_interface.delete_on_termination: "bool" â€” optional.
# network_interface.device_index: "number" â€” required.
# network_interface.network_card_index: "number" â€” optional.
# network_interface.network_interface_id: "string" â€” required.
# private_dns_name_options { ... } â€” nested block (list; min=0; max=1)
# private_dns_name_options.enable_resource_name_dns_a_record: "bool" â€” optional, computed/defaultable.
# private_dns_name_options.enable_resource_name_dns_aaaa_record: "bool" â€” optional, computed/defaultable.
# private_dns_name_options.hostname_type: "string" â€” optional, computed/defaultable.
# root_block_device { ... } â€” nested block (list; min=0; max=1)
# root_block_device.delete_on_termination: "bool" â€” optional.
# root_block_device.device_name: "string" â€” computed-only.
# root_block_device.encrypted: "bool" â€” optional, computed/defaultable.
# root_block_device.iops: "number" â€” optional, computed/defaultable.
# root_block_device.kms_key_id: "string" â€” optional, computed/defaultable.
# root_block_device.tags: ["map","string"] â€” optional.
# root_block_device.tags_all: ["map","string"] â€” optional, computed/defaultable.
# root_block_device.throughput: "number" â€” optional, computed/defaultable.
# root_block_device.volume_id: "string" â€” computed-only.
# root_block_device.volume_size: "number" â€” optional, computed/defaultable.
# root_block_device.volume_type: "string" â€” optional, computed/defaultable.
# timeouts { ... } â€” nested block (single; min=0; max=unspecified)
# timeouts.create: "string" â€” optional.
# timeouts.delete: "string" â€” optional.
# timeouts.read: "string" â€” optional.
# timeouts.update: "string" â€” optional.
