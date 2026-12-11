# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# export_custom_routes: "bool" â€” optional. Whether to export the custom routes to the peer network. Defaults to false.
# export_subnet_routes_with_public_ip: "bool" â€” optional.
# id: "string" â€” optional, computed/defaultable.
# import_custom_routes: "bool" â€” optional. Whether to export the custom routes from the peer network. Defaults to false.
# import_subnet_routes_with_public_ip: "bool" â€” optional.
# name: "string" â€” required. Name of the peering.
# network: "string" â€” required. The primary network of the peering.
# peer_network: "string" â€” required. The peer network in the peering. The peer network may belong to a different project.
# stack_type: "string" â€” optional. Which IP version(s) of traffic and routes are allowed to be imported or exported between peer networks. The default value is IPV4_ONLY. Possible values: ["IPV4_ONLY", "IPV4_IPV6"]
# state: "string" â€” computed-only. State for the peering, either ACTIVE or INACTIVE. The peering is ACTIVE when there's a matching configuration in the peer network.
# state_details: "string" â€” computed-only. Details about the current state of the peering.
# update_strategy: "string" â€” optional. The update strategy determines the semantics for updates and deletes to the peering connection configuration. The default value is INDEPENDENT. Possible values: ["INDEPENDENT", "CONSENSUS"]
# timeouts { ... } â€” nested block (single; min=0; max=unspecified)
# timeouts.create: "string" â€” optional.
# timeouts.delete: "string" â€” optional.
# timeouts.update: "string" â€” optional.
