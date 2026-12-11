# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# creation_time: "string" â€” computed-only. The time that this resource was created on the server. This is in RFC3339 text format.
# description: "string" â€” optional. A textual description field. Defaults to 'Managed by Terraform'.
# dns_name: "string" â€” required. The DNS name of this managed zone, for instance "example.com.".
# effective_labels: ["map","string"] â€” computed-only. All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Terraform, other clients and services.
# force_destroy: "bool" â€” optional. Set this true to delete all records in the zone.
# id: "string" â€” optional, computed/defaultable.
# labels: ["map","string"] â€” optional. A set of key/value label pairs to assign to this ManagedZone. **Note**: This field is non-authoritative, and will only manage the labels present in your configuration. Please refer to the field 'effective_labels' for all of the labels present on the resource.
# managed_zone_id: "number" â€” computed-only. Unique identifier for the resource; defined by the server.
# name: "string" â€” required. User assigned name for this resource. Must be unique within the project.
# name_servers: ["list","string"] â€” computed-only. Delegate your managed_zone to these virtual name servers; defined by the server
# project: "string" â€” optional, computed/defaultable.
# terraform_labels: ["map","string"] â€” computed-only. The combination of labels configured directly on the resource and default labels configured on the provider.
# visibility: "string" â€” optional. The zone's visibility: public zones are exposed to the Internet, while private zones are visible only to Virtual Private Cloud resources. Default value: "public" Possible values: ["private", "public"]
# cloud_logging_config { ... } â€” nested block (list; min=0; max=1)
# cloud_logging_config.enable_logging: "bool" â€” required. If set, enable query logging for this ManagedZone. False by default, making logging opt-in.
# dnssec_config { ... } â€” nested block (list; min=0; max=1)
# dnssec_config.kind: "string" â€” optional. Identifies what kind of resource this is
# dnssec_config.non_existence: "string" â€” optional, computed/defaultable. Specifies the mechanism used to provide authenticated denial-of-existence responses. non_existence can only be updated when the state is 'off'. Possible values: ["nsec", "nsec3"]
# dnssec_config.state: "string" â€” optional. Specifies whether DNSSEC is enabled, and what mode it is in Possible values: ["off", "on", "transfer"]
# dnssec_config.default_key_specs { ... } â€” nested block (list; min=0; max=unspecified)
# dnssec_config.default_key_specs.algorithm: "string" â€” optional. String mnemonic specifying the DNSSEC algorithm of this key Possible values: ["ecdsap256sha256", "ecdsap384sha384", "rsasha1", "rsasha256", "rsasha512"]
# dnssec_config.default_key_specs.key_length: "number" â€” optional. Length of the keys in bits
# dnssec_config.default_key_specs.key_type: "string" â€” optional. Specifies whether this is a key signing key (KSK) or a zone signing key (ZSK). Key signing keys have the Secure Entry Point flag set and, when active, will only be used to sign resource record sets of type DNSKEY. Zone signing keys do not have the Secure Entry Point flag set and will be used to sign all other types of resource record sets. Possible values: ["keySigning", "zoneSigning"]
# dnssec_config.default_key_specs.kind: "string" â€” optional. Identifies what kind of resource this is
# forwarding_config { ... } â€” nested block (list; min=0; max=1)
# forwarding_config.target_name_servers { ... } â€” nested block (set; min=1; max=unspecified)
# forwarding_config.target_name_servers.domain_name: "string" â€” optional. Fully qualified domain name for the forwarding target.
# forwarding_config.target_name_servers.forwarding_path: "string" â€” optional. Forwarding path for this TargetNameServer. If unset or 'default' Cloud DNS will make forwarding decision based on address ranges, i.e. RFC1918 addresses go to the VPC, Non-RFC1918 addresses go to the Internet. When set to 'private', Cloud DNS will always send queries through VPC for this target Possible values: ["default", "private"]
# forwarding_config.target_name_servers.ipv4_address: "string" â€” optional. IPv4 address of a target name server.
# peering_config { ... } â€” nested block (list; min=0; max=1)
# peering_config.target_network { ... } â€” nested block (list; min=1; max=1)
# peering_config.target_network.network_url: "string" â€” required. The id or fully qualified URL of the VPC network to forward queries to. This should be formatted like 'projects/{project}/global/networks/{network}' or 'https://www.googleapis.com/compute/v1/projects/{project}/global/networks/{network}'
# private_visibility_config { ... } â€” nested block (list; min=0; max=1)
# private_visibility_config.gke_clusters { ... } â€” nested block (list; min=0; max=unspecified)
# private_visibility_config.gke_clusters.gke_cluster_name: "string" â€” required. The resource name of the cluster to bind this ManagedZone to. This should be specified in the format like 'projects/*/locations/*/clusters/*'
# private_visibility_config.networks { ... } â€” nested block (set; min=0; max=unspecified)
# private_visibility_config.networks.network_url: "string" â€” required. The id or fully qualified URL of the VPC network to bind to. This should be formatted like 'projects/{project}/global/networks/{network}' or 'https://www.googleapis.com/compute/v1/projects/{project}/global/networks/{network}'
# timeouts { ... } â€” nested block (single; min=0; max=unspecified)
# timeouts.create: "string" â€” optional.
# timeouts.delete: "string" â€” optional.
# timeouts.update: "string" â€” optional.
