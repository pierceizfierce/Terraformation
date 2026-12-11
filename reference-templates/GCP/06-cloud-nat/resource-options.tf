# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# auto_network_tier: "string" â€” optional, computed/defaultable. The network tier to use when automatically reserving NAT IP addresses. Must be one of: PREMIUM, STANDARD. If not specified, then the current project-level default tier is used. Possible values: ["PREMIUM", "STANDARD"]
# drain_nat_ips: ["set","string"] â€” optional, computed/defaultable. A list of URLs of the IP resources to be drained. These IPs must be valid static external IPs that have been assigned to the NAT.
# enable_dynamic_port_allocation: "bool" â€” optional, computed/defaultable. Enable Dynamic Port Allocation. If minPortsPerVm is set, minPortsPerVm must be set to a power of two greater than or equal to 32. If minPortsPerVm is not set, a minimum of 32 ports will be allocated to a VM from this NAT config. If maxPortsPerVm is set, maxPortsPerVm must be set to a power of two greater than minPortsPerVm. If maxPortsPerVm is not set, a maximum of 65536 ports will be allocated to a VM from this NAT config. Mutually exclusive with enableEndpointIndependentMapping.
# enable_endpoint_independent_mapping: "bool" â€” optional, computed/defaultable. Enable endpoint independent mapping. For more information see the [official documentation](https://cloud.google.com/nat/docs/overview#specs-rfcs).
# endpoint_types: ["list","string"] â€” optional, computed/defaultable. Specifies the endpoint Types supported by the NAT Gateway. Supported values include: 'ENDPOINT_TYPE_VM', 'ENDPOINT_TYPE_SWG', 'ENDPOINT_TYPE_MANAGED_PROXY_LB'.
# icmp_idle_timeout_sec: "number" â€” optional. Timeout (in seconds) for ICMP connections. Defaults to 30s if not set.
# id: "string" â€” optional, computed/defaultable.
# initial_nat_ips: ["set","string"] â€” optional. Self-links of NAT IPs to be used as initial value for creation alongside a RouterNatAddress resource. Conflicts with natIps and drainNatIps. Only valid if natIpAllocateOption is set to MANUAL_ONLY.
# max_ports_per_vm: "number" â€” optional. Maximum number of ports allocated to a VM from this NAT. This field can only be set when enableDynamicPortAllocation is enabled.
# min_ports_per_vm: "number" â€” optional, computed/defaultable. Minimum number of ports allocated to a VM from this NAT. Defaults to 64 for static port allocation and 32 dynamic port allocation if not set.
# name: "string" â€” required. Name of the NAT service. The name must be 1-63 characters long and comply with RFC1035.
# nat_ip_allocate_option: "string" â€” optional. How external IPs should be allocated for this NAT. Valid values are 'AUTO_ONLY' for only allowing NAT IPs allocated by Google Cloud Platform, or 'MANUAL_ONLY' for only user-allocated NAT IP addresses. Possible values: ["MANUAL_ONLY", "AUTO_ONLY"]
# nat_ips: ["set","string"] â€” optional, computed/defaultable. Self-links of NAT IPs. Only valid if natIpAllocateOption is set to MANUAL_ONLY. If this field is used alongside with a count created list of address resources 'google_compute_address.foobar.*.self_link', the access level resource for the address resource must have a 'lifecycle' block with 'create_before_destroy = true' so the number of resources can be increased/decreased without triggering the 'resourceInUseByAnotherResource' error.
# project: "string" â€” optional, computed/defaultable.
# region: "string" â€” optional, computed/defaultable. Region where the router and NAT reside.
# router: "string" â€” required. The name of the Cloud Router in which this NAT will be configured.
# source_subnetwork_ip_ranges_to_nat: "string" â€” required. How NAT should be configured per Subnetwork. If 'ALL_SUBNETWORKS_ALL_IP_RANGES', all of the IP ranges in every Subnetwork are allowed to Nat. If 'ALL_SUBNETWORKS_ALL_PRIMARY_IP_RANGES', all of the primary IP ranges in every Subnetwork are allowed to Nat. 'LIST_OF_SUBNETWORKS': A list of Subnetworks are allowed to Nat (specified in the field subnetwork below). Note that if this field contains ALL_SUBNETWORKS_ALL_IP_RANGES or ALL_SUBNETWORKS_ALL_PRIMARY_IP_RANGES, then there should not be any other RouterNat section in any Router for this network in this region. Possible values: ["ALL_SUBNETWORKS_ALL_IP_RANGES", "ALL_SUBNETWORKS_ALL_PRIMARY_IP_RANGES", "LIST_OF_SUBNETWORKS"]
# source_subnetwork_ip_ranges_to_nat64: "string" â€” optional. Specify the Nat option for NAT64, which can take one of the following values: ALL_IPV6_SUBNETWORKS: All of the IP ranges in every Subnetwork are allowed to Nat. LIST_OF_IPV6_SUBNETWORKS: A list of Subnetworks are allowed to Nat (specified in the field nat64Subnetwork below). Note that if this field contains NAT64_ALL_V6_SUBNETWORKS no other Router.Nat section in this region can also enable NAT64 for any Subnetworks in this network. Other Router.Nat sections can still be present to enable NAT44 only. Possible values: ["ALL_IPV6_SUBNETWORKS", "LIST_OF_IPV6_SUBNETWORKS"]
# tcp_established_idle_timeout_sec: "number" â€” optional. Timeout (in seconds) for TCP established connections. Defaults to 1200s if not set.
# tcp_time_wait_timeout_sec: "number" â€” optional. Timeout (in seconds) for TCP connections that are in TIME_WAIT state. Defaults to 120s if not set.
# tcp_transitory_idle_timeout_sec: "number" â€” optional. Timeout (in seconds) for TCP transitory connections. Defaults to 30s if not set.
# type: "string" â€” optional. Indicates whether this NAT is used for public or private IP translation. If unspecified, it defaults to PUBLIC. If 'PUBLIC' NAT used for public IP translation. If 'PRIVATE' NAT used for private IP translation. Default value: "PUBLIC" Possible values: ["PUBLIC", "PRIVATE"]
# udp_idle_timeout_sec: "number" â€” optional. Timeout (in seconds) for UDP connections. Defaults to 30s if not set.
# log_config { ... } â€” nested block (list; min=0; max=1)
# log_config.enable: "bool" â€” required. Indicates whether or not to export logs.
# log_config.filter: "string" â€” required. Specifies the desired filtering of logs on this NAT. Possible values: ["ERRORS_ONLY", "TRANSLATIONS_ONLY", "ALL"]
# nat64_subnetwork { ... } â€” nested block (set; min=0; max=unspecified)
# nat64_subnetwork.name: "string" â€” required. Self-link of the subnetwork resource that will use NAT64
# rules { ... } â€” nested block (set; min=0; max=unspecified)
# rules.description: "string" â€” optional. An optional description of this rule.
# rules.match: "string" â€” required. CEL expression that specifies the match condition that egress traffic from a VM is evaluated against. If it evaluates to true, the corresponding action is enforced. The following examples are valid match expressions for public NAT: "inIpRange(destination.ip, '1.1.0.0/16') \|\| inIpRange(destination.ip, '2.2.0.0/16')" "destination.ip == '1.1.0.1' \|\| destination.ip == '8.8.8.8'" The following example is a valid match expression for private NAT: "nexthop.hub == 'https://networkconnectivity.googleapis.com/v1alpha1/projects/my-project/global/hub/hub-1'"
# rules.rule_number: "number" â€” required. An integer uniquely identifying a rule in the list. The rule number must be a positive value between 0 and 65000, and must be unique among rules within a NAT.
# rules.action { ... } â€” nested block (list; min=0; max=1)
# rules.action.source_nat_active_ips: ["set","string"] â€” optional. A list of URLs of the IP resources used for this NAT rule. These IP addresses must be valid static external IP addresses assigned to the project. This field is used for public NAT.
# rules.action.source_nat_active_ranges: ["set","string"] â€” optional. A list of URLs of the subnetworks used as source ranges for this NAT Rule. These subnetworks must have purpose set to PRIVATE_NAT. This field is used for private NAT.
# rules.action.source_nat_drain_ips: ["set","string"] â€” optional. A list of URLs of the IP resources to be drained. These IPs must be valid static external IPs that have been assigned to the NAT. These IPs should be used for updating/patching a NAT rule only. This field is used for public NAT.
# rules.action.source_nat_drain_ranges: ["set","string"] â€” optional. A list of URLs of subnetworks representing source ranges to be drained. This is only supported on patch/update, and these subnetworks must have previously been used as active ranges in this NAT Rule. This field is used for private NAT.
# subnetwork { ... } â€” nested block (set; min=0; max=unspecified)
# subnetwork.name: "string" â€” required. Self-link of subnetwork to NAT
# subnetwork.secondary_ip_range_names: ["set","string"] â€” optional. List of the secondary ranges of the subnetwork that are allowed to use NAT. This can be populated only if 'LIST_OF_SECONDARY_IP_RANGES' is one of the values in sourceIpRangesToNat
# subnetwork.source_ip_ranges_to_nat: ["set","string"] â€” required. List of options for which source IPs in the subnetwork should have NAT enabled. Supported values include: 'ALL_IP_RANGES', 'LIST_OF_SECONDARY_IP_RANGES', 'PRIMARY_IP_RANGE'.
# timeouts { ... } â€” nested block (single; min=0; max=unspecified)
# timeouts.create: "string" â€” optional.
# timeouts.delete: "string" â€” optional.
# timeouts.update: "string" â€” optional.
