# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# allow_forwarded_traffic: "bool" â€” optional.
# allow_gateway_transit: "bool" â€” optional.
# allow_virtual_network_access: "bool" â€” optional.
# id: "string" â€” optional, computed/defaultable.
# local_subnet_names: ["list","string"] â€” optional.
# name: "string" â€” required.
# only_ipv6_peering_enabled: "bool" â€” optional.
# peer_complete_virtual_networks_enabled: "bool" â€” optional.
# remote_subnet_names: ["list","string"] â€” optional.
# remote_virtual_network_id: "string" â€” required.
# resource_group_name: "string" â€” required.
# triggers: ["map","string"] â€” optional.
# use_remote_gateways: "bool" â€” optional.
# virtual_network_name: "string" â€” required.
# timeouts { ... } â€” nested block (single; min=0; max=unspecified)
# timeouts.create: "string" â€” optional.
# timeouts.delete: "string" â€” optional.
# timeouts.read: "string" â€” optional.
# timeouts.update: "string" â€” optional.
