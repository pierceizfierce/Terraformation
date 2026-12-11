# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# create_time: "string" â€” computed-only. Output only. The time the hub was created.
# description: "string" â€” optional. An optional description of the hub.
# effective_labels: ["map","string"] â€” computed-only. All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Terraform, other clients and services.
# export_psc: "bool" â€” optional, computed/defaultable. Whether Private Service Connect transitivity is enabled for the hub. If true, Private Service Connect endpoints in VPC spokes attached to the hub are made accessible to other VPC spokes attached to the hub. The default value is false.
# id: "string" â€” optional, computed/defaultable.
# labels: ["map","string"] â€” optional. Optional labels in key:value format. For more information about labels, see [Requirements for labels](https://cloud.google.com/resource-manager/docs/creating-managing-labels#requirements). **Note**: This field is non-authoritative, and will only manage the labels present in your configuration. Please refer to the field 'effective_labels' for all of the labels present on the resource.
# name: "string" â€” optional, computed/defaultable. Immutable. The name of the hub. Hub names must be unique. They use the following form: 'projects/{project_number}/locations/global/hubs/{hub_id}'
# policy_mode: "string" â€” optional, computed/defaultable. Optional. The policy mode of this hub. This field can be either PRESET or CUSTOM. If unspecified, the policyMode defaults to PRESET. Possible values: ["CUSTOM", "PRESET"]
# preset_topology: "string" â€” optional, computed/defaultable. Optional. The topology implemented in this hub. Currently, this field is only used when policyMode = PRESET. The available preset topologies are MESH and STAR. If presetTopology is unspecified and policyMode = PRESET, the presetTopology defaults to MESH. When policyMode = CUSTOM, the presetTopology is set to PRESET_TOPOLOGY_UNSPECIFIED. Possible values: ["MESH", "STAR", "HYBRID_INSPECTION"]
# project: "string" â€” optional, computed/defaultable.
# routing_vpcs: ["list",["object",{"uri":"string"}]] â€” computed-only. The VPC network associated with this hub's spokes. All of the VPN tunnels, VLAN attachments, and router appliance instances referenced by this hub's spokes must belong to this VPC network. This field is read-only. Network Connectivity Center automatically populates it based on the set of spokes attached to the hub.
# state: "string" â€” computed-only. Output only. The current lifecycle state of this hub.
# terraform_labels: ["map","string"] â€” computed-only. The combination of labels configured directly on the resource and default labels configured on the provider.
# unique_id: "string" â€” computed-only. Output only. The Google-generated UUID for the hub. This value is unique across all hub resources. If a hub is deleted and another with the same name is created, the new hub is assigned a different unique_id.
# update_time: "string" â€” computed-only. Output only. The time the hub was last updated.
# timeouts { ... } â€” nested block (single; min=0; max=unspecified)
# timeouts.create: "string" â€” optional.
# timeouts.delete: "string" â€” optional.
# timeouts.update: "string" â€” optional.
