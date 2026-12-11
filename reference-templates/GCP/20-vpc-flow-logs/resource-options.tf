# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# aggregation_interval: "string" â€” optional, computed/defaultable. Optional. The aggregation interval for the logs. Default value is INTERVAL_5_SEC. Possible values: AGGREGATION_INTERVAL_UNSPECIFIED INTERVAL_5_SEC INTERVAL_30_SEC INTERVAL_1_MIN INTERVAL_5_MIN INTERVAL_10_MIN INTERVAL_15_MIN
# create_time: "string" â€” computed-only. Output only. The time the config was created.
# description: "string" â€” optional. Optional. The user-supplied description of the VPC Flow Logs configuration. Maximum of 512 characters.
# effective_labels: ["map","string"] â€” computed-only. All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Terraform, other clients and services.
# filter_expr: "string" â€” optional. Optional. Export filter used to define which VPC Flow Logs should be logged.
# flow_sampling: "number" â€” optional, computed/defaultable. Optional. The value of the field must be in (0, 1]. The sampling rate of VPC Flow Logs where 1.0 means all collected logs are reported. Setting the sampling rate to 0.0 is not allowed. If you want to disable VPC Flow Logs, use the state field instead. Default value is 1.0.
# id: "string" â€” optional, computed/defaultable.
# interconnect_attachment: "string" â€” optional. Traffic will be logged from the Interconnect Attachment. Format: projects/{project_id}/regions/{region}/interconnectAttachments/{name}
# labels: ["map","string"] â€” optional. Optional. Resource labels to represent user-provided metadata. **Note**: This field is non-authoritative, and will only manage the labels present in your configuration. Please refer to the field 'effective_labels' for all of the labels present on the resource.
# location: "string" â€” required. Resource ID segment making up resource 'name'. It identifies the resource within its parent collection as described in https://google.aip.dev/122. See documentation for resource type 'networkmanagement.googleapis.com/VpcFlowLogsConfig'.
# metadata: "string" â€” optional, computed/defaultable. Optional. Configures whether all, none or a subset of metadata fields should be added to the reported VPC flow logs. Default value is INCLUDE_ALL_METADATA. Possible values: METADATA_UNSPECIFIED INCLUDE_ALL_METADATA EXCLUDE_ALL_METADATA CUSTOM_METADATA
# metadata_fields: ["list","string"] â€” optional. Optional. Custom metadata fields to include in the reported VPC flow logs. Can only be specified if \"metadata\" was set to CUSTOM_METADATA.
# name: "string" â€” computed-only. Identifier. Unique name of the configuration using the form: 'projects/{project_id}/locations/global/vpcFlowLogsConfigs/{vpc_flow_logs_config_id}'
# project: "string" â€” optional, computed/defaultable.
# state: "string" â€” optional, computed/defaultable. Optional. The state of the VPC Flow Log configuration. Default value is ENABLED. When creating a new configuration, it must be enabled. Possible values: STATE_UNSPECIFIED ENABLED DISABLED
# target_resource_state: "string" â€” computed-only. Describes the state of the configured target resource for diagnostic purposes. Possible values: TARGET_RESOURCE_STATE_UNSPECIFIED TARGET_RESOURCE_EXISTS TARGET_RESOURCE_DOES_NOT_EXIST
# terraform_labels: ["map","string"] â€” computed-only. The combination of labels configured directly on the resource and default labels configured on the provider.
# update_time: "string" â€” computed-only. Output only. The time the config was updated.
# vpc_flow_logs_config_id: "string" â€” required. Required. ID of the 'VpcFlowLogsConfig'.
# vpn_tunnel: "string" â€” optional. Traffic will be logged from the VPN Tunnel. Format: projects/{project_id}/regions/{region}/vpnTunnels/{name}
# timeouts { ... } â€” nested block (single; min=0; max=unspecified)
# timeouts.create: "string" â€” optional.
# timeouts.delete: "string" â€” optional.
# timeouts.update: "string" â€” optional.
