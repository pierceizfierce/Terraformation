# google_dns_managed_zone: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `creation_time` | `"string"` | computed-only | The time that this resource was created on the server. This is in RFC3339 text format. |
| `description` | `"string"` | optional | A textual description field. Defaults to 'Managed by Terraform'. |
| `dns_name` | `"string"` | required | The DNS name of this managed zone, for instance "example.com.". |
| `effective_labels` | `["map","string"]` | computed-only | All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Terraform, other clients and services. |
| `force_destroy` | `"bool"` | optional | Set this true to delete all records in the zone. |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `labels` | `["map","string"]` | optional | A set of key/value label pairs to assign to this ManagedZone. **Note**: This field is non-authoritative, and will only manage the labels present in your configuration. Please refer to the field 'effective_labels' for all of the labels present on the resource. |
| `managed_zone_id` | `"number"` | computed-only | Unique identifier for the resource; defined by the server. |
| `name` | `"string"` | required | User assigned name for this resource. Must be unique within the project. |
| `name_servers` | `["list","string"]` | computed-only | Delegate your managed_zone to these virtual name servers; defined by the server |
| `project` | `"string"` | optional, computed/defaultable | See provider docs |
| `terraform_labels` | `["map","string"]` | computed-only | The combination of labels configured directly on the resource and default labels configured on the provider. |
| `visibility` | `"string"` | optional | The zone's visibility: public zones are exposed to the Internet, while private zones are visible only to Virtual Private Cloud resources. Default value: "public" Possible values: ["private", "public"] |
| `cloud_logging_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `cloud_logging_config.enable_logging` | `"bool"` | required | If set, enable query logging for this ManagedZone. False by default, making logging opt-in. |
| `dnssec_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `dnssec_config.kind` | `"string"` | optional | Identifies what kind of resource this is |
| `dnssec_config.non_existence` | `"string"` | optional, computed/defaultable | Specifies the mechanism used to provide authenticated denial-of-existence responses. non_existence can only be updated when the state is 'off'. Possible values: ["nsec", "nsec3"] |
| `dnssec_config.state` | `"string"` | optional | Specifies whether DNSSEC is enabled, and what mode it is in Possible values: ["off", "on", "transfer"] |
| `dnssec_config.default_key_specs` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `dnssec_config.default_key_specs.algorithm` | `"string"` | optional | String mnemonic specifying the DNSSEC algorithm of this key Possible values: ["ecdsap256sha256", "ecdsap384sha384", "rsasha1", "rsasha256", "rsasha512"] |
| `dnssec_config.default_key_specs.key_length` | `"number"` | optional | Length of the keys in bits |
| `dnssec_config.default_key_specs.key_type` | `"string"` | optional | Specifies whether this is a key signing key (KSK) or a zone signing key (ZSK). Key signing keys have the Secure Entry Point flag set and, when active, will only be used to sign resource record sets of type DNSKEY. Zone signing keys do not have the Secure Entry Point flag set and will be used to sign all other types of resource record sets. Possible values: ["keySigning", "zoneSigning"] |
| `dnssec_config.default_key_specs.kind` | `"string"` | optional | Identifies what kind of resource this is |
| `forwarding_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `forwarding_config.target_name_servers` | nested block | set; min=1; max=unspecified | Consult provider docs for interactions |
| `forwarding_config.target_name_servers.domain_name` | `"string"` | optional | Fully qualified domain name for the forwarding target. |
| `forwarding_config.target_name_servers.forwarding_path` | `"string"` | optional | Forwarding path for this TargetNameServer. If unset or 'default' Cloud DNS will make forwarding decision based on address ranges, i.e. RFC1918 addresses go to the VPC, Non-RFC1918 addresses go to the Internet. When set to 'private', Cloud DNS will always send queries through VPC for this target Possible values: ["default", "private"] |
| `forwarding_config.target_name_servers.ipv4_address` | `"string"` | optional | IPv4 address of a target name server. |
| `peering_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `peering_config.target_network` | nested block | list; min=1; max=1 | Consult provider docs for interactions |
| `peering_config.target_network.network_url` | `"string"` | required | The id or fully qualified URL of the VPC network to forward queries to. This should be formatted like 'projects/{project}/global/networks/{network}' or 'https://www.googleapis.com/compute/v1/projects/{project}/global/networks/{network}' |
| `private_visibility_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `private_visibility_config.gke_clusters` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `private_visibility_config.gke_clusters.gke_cluster_name` | `"string"` | required | The resource name of the cluster to bind this ManagedZone to. This should be specified in the format like 'projects/*/locations/*/clusters/*' |
| `private_visibility_config.networks` | nested block | set; min=0; max=unspecified | Consult provider docs for interactions |
| `private_visibility_config.networks.network_url` | `"string"` | required | The id or fully qualified URL of the VPC network to bind to. This should be formatted like 'projects/{project}/global/networks/{network}' or 'https://www.googleapis.com/compute/v1/projects/{project}/global/networks/{network}' |
| `timeouts` | nested block | single; min=0; max=unspecified | Consult provider docs for interactions |
| `timeouts.create` | `"string"` | optional | See provider docs |
| `timeouts.delete` | `"string"` | optional | See provider docs |
| `timeouts.update` | `"string"` | optional | See provider docs |
