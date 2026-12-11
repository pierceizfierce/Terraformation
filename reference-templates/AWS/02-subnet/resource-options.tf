# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# arn: "string" — computed-only.
# assign_ipv6_address_on_creation: "bool" — optional.
# availability_zone: "string" — optional, computed/defaultable.
# availability_zone_id: "string" — optional, computed/defaultable.
# cidr_block: "string" — optional.
# customer_owned_ipv4_pool: "string" — optional.
# enable_dns64: "bool" — optional.
# enable_lni_at_device_index: "number" — optional.
# enable_resource_name_dns_a_record_on_launch: "bool" — optional.
# enable_resource_name_dns_aaaa_record_on_launch: "bool" — optional.
# id: "string" — optional, computed/defaultable.
# ipv6_cidr_block: "string" — optional.
# ipv6_cidr_block_association_id: "string" — computed-only.
# ipv6_native: "bool" — optional.
# map_customer_owned_ip_on_launch: "bool" — optional.
# map_public_ip_on_launch: "bool" — optional.
# outpost_arn: "string" — optional.
# owner_id: "string" — computed-only.
# private_dns_hostname_type_on_launch: "string" — optional, computed/defaultable.
# tags: ["map","string"] — optional.
# tags_all: ["map","string"] — optional, computed/defaultable.
# vpc_id: "string" — required.
# timeouts { ... } — nested block (single; min=0; max=unspecified)
# timeouts.create: "string" — optional.
# timeouts.delete: "string" — optional.
