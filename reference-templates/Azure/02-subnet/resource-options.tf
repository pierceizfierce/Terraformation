# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# address_prefixes: ["list","string"] — optional.
# default_outbound_access_enabled: "bool" — optional.
# id: "string" — optional, computed/defaultable.
# name: "string" — required.
# private_endpoint_network_policies: "string" — optional.
# private_link_service_network_policies_enabled: "bool" — optional.
# resource_group_name: "string" — required.
# service_endpoint_policy_ids: ["set","string"] — optional.
# service_endpoints: ["set","string"] — optional.
# sharing_scope: "string" — optional.
# virtual_network_name: "string" — required.
# delegation { ... } — nested block (list; min=0; max=unspecified)
# delegation.name: "string" — required.
# delegation.service_delegation { ... } — nested block (list; min=1; max=1)
# delegation.service_delegation.actions: ["set","string"] — optional.
# delegation.service_delegation.name: "string" — required.
# ip_address_pool { ... } — nested block (list; min=0; max=1)
# ip_address_pool.allocated_ip_address_prefixes: ["list","string"] — computed-only.
# ip_address_pool.id: "string" — required.
# ip_address_pool.number_of_ip_addresses: "string" — required.
# timeouts { ... } — nested block (single; min=0; max=unspecified)
# timeouts.create: "string" — optional.
# timeouts.delete: "string" — optional.
# timeouts.read: "string" — optional.
# timeouts.update: "string" — optional.
