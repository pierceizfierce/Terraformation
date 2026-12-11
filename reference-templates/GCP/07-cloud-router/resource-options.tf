# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# creation_timestamp: "string" â€” computed-only. Creation timestamp in RFC3339 text format.
# description: "string" â€” optional. An optional description of this resource.
# encrypted_interconnect_router: "bool" â€” optional. Indicates if a router is dedicated for use with encrypted VLAN attachments (interconnectAttachments).
# id: "string" â€” optional, computed/defaultable.
# name: "string" â€” required. Name of the resource. The name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression '[a-z]([-a-z0-9]*[a-z0-9])?' which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
# network: "string" â€” optional. A reference to the network to which this router belongs.
# project: "string" â€” optional, computed/defaultable.
# region: "string" â€” optional, computed/defaultable. Region where the router resides.
# self_link: "string" â€” computed-only.
# bgp { ... } â€” nested block (list; min=0; max=1)
# bgp.advertise_mode: "string" â€” optional. User-specified flag to indicate which mode to use for advertisement. Default value: "DEFAULT" Possible values: ["DEFAULT", "CUSTOM"]
# bgp.advertised_groups: ["list","string"] â€” optional. User-specified list of prefix groups to advertise in custom mode. This field can only be populated if advertiseMode is CUSTOM and is advertised to all peers of the router. These groups will be advertised in addition to any specified prefixes. Leave this field blank to advertise no custom groups. This enum field has the one valid value: ALL_SUBNETS
# bgp.asn: "number" â€” required. Local BGP Autonomous System Number (ASN). Must be an RFC6996 private ASN, either 16-bit or 32-bit. The value will be fixed for this router resource. All VPN tunnels that link to this router will have the same local ASN.
# bgp.identifier_range: "string" â€” optional, computed/defaultable. Explicitly specifies a range of valid BGP Identifiers for this Router. It is provided as a link-local IPv4 range (from 169.254.0.0/16), of size at least /30, even if the BGP sessions are over IPv6. It must not overlap with any IPv4 BGP session ranges. Other vendors commonly call this router ID.
# bgp.keepalive_interval: "number" â€” optional. The interval in seconds between BGP keepalive messages that are sent to the peer. Hold time is three times the interval at which keepalive messages are sent, and the hold time is the maximum number of seconds allowed to elapse between successive keepalive messages that BGP receives from a peer. BGP will use the smaller of either the local hold time value or the peer's hold time value as the hold time for the BGP connection between the two peers. If set, this value must be between 20 and 60. The default is 20.
# bgp.advertised_ip_ranges { ... } â€” nested block (set; min=0; max=unspecified)
# bgp.advertised_ip_ranges.description: "string" â€” optional. User-specified description for the IP range.
# bgp.advertised_ip_ranges.range: "string" â€” required. The IP range to advertise. The value must be a CIDR-formatted string.
# md5_authentication_keys { ... } â€” nested block (list; min=0; max=1)
# md5_authentication_keys.key: "string" â€” required. Value of the key used for MD5 authentication.
# md5_authentication_keys.name: "string" â€” required. Name used to identify the key. Must be unique within a router. Must be referenced by exactly one bgpPeer. Must comply with RFC1035.
# params { ... } â€” nested block (list; min=0; max=1)
# params.resource_manager_tags: ["map","string"] â€” optional. Resource manager tags to be bound to the router. Tag keys and values have the same definition as resource manager tags. Keys must be in the format tagKeys/{tag_key_id}, and values are in the format tagValues/456.
# timeouts { ... } â€” nested block (single; min=0; max=unspecified)
# timeouts.create: "string" â€” optional.
# timeouts.delete: "string" â€” optional.
# timeouts.update: "string" â€” optional.
