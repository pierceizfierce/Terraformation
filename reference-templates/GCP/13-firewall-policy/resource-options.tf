# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# creation_timestamp: "string" â€” computed-only. Creation timestamp in RFC3339 text format.
# description: "string" â€” optional. An optional description of this resource. Provide this property when you create the resource.
# fingerprint: "string" â€” computed-only. Fingerprint of the resource. This field is used internally during updates of this resource.
# id: "string" â€” optional, computed/defaultable.
# name: "string" â€” required. User-provided name of the Network firewall policy. The name should be unique in the project in which the firewall policy is created. The name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression [a-z]([-a-z0-9]*[a-z0-9])? which means the first character must be a lowercase letter, and all following characters must be a dash, lowercase letter, or digit, except the last character, which cannot be a dash.
# network_firewall_policy_id: "string" â€” computed-only. The unique identifier for the resource. This identifier is defined by the server.
# policy_type: "string" â€” optional, computed/defaultable. Policy type is used to determine which resources (networks) the policy can be associated with. A policy can be associated with a network only if the network has the matching policyType in its network profile. Different policy types may support some of the Firewall Rules features. Possible values: ["VPC_POLICY"]
# project: "string" â€” optional, computed/defaultable.
# rule_tuple_count: "number" â€” computed-only. Total count of all firewall policy rule tuples. A firewall policy can not exceed a set number of tuples.
# self_link: "string" â€” computed-only. Server-defined URL for the resource.
# self_link_with_id: "string" â€” computed-only. Server-defined URL for this resource with the resource id.
# timeouts { ... } â€” nested block (single; min=0; max=unspecified)
# timeouts.create: "string" â€” optional.
# timeouts.delete: "string" â€” optional.
# timeouts.update: "string" â€” optional.
