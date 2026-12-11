# aws_eks_node_group: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `ami_type` | `"string"` | optional, computed/defaultable | See provider docs |
| `arn` | `"string"` | computed-only | See provider docs |
| `capacity_type` | `"string"` | optional, computed/defaultable | See provider docs |
| `cluster_name` | `"string"` | required | See provider docs |
| `disk_size` | `"number"` | optional, computed/defaultable | See provider docs |
| `force_update_version` | `"bool"` | optional | See provider docs |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `instance_types` | `["list","string"]` | optional, computed/defaultable | See provider docs |
| `labels` | `["map","string"]` | optional | See provider docs |
| `node_group_name` | `"string"` | optional, computed/defaultable | See provider docs |
| `node_group_name_prefix` | `"string"` | optional, computed/defaultable | See provider docs |
| `node_role_arn` | `"string"` | required | See provider docs |
| `release_version` | `"string"` | optional, computed/defaultable | See provider docs |
| `resources` | `["list",["object",{"autoscaling_groups":["list",["object",{"name":"string"}]],"remote_access_security_group_id":"string"}]]` | computed-only | See provider docs |
| `status` | `"string"` | computed-only | See provider docs |
| `subnet_ids` | `["set","string"]` | required | See provider docs |
| `tags` | `["map","string"]` | optional | See provider docs |
| `tags_all` | `["map","string"]` | optional, computed/defaultable | See provider docs |
| `version` | `"string"` | optional, computed/defaultable | See provider docs |
| `launch_template` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `launch_template.id` | `"string"` | optional, computed/defaultable | See provider docs |
| `launch_template.name` | `"string"` | optional, computed/defaultable | See provider docs |
| `launch_template.version` | `"string"` | required | See provider docs |
| `node_repair_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `node_repair_config.enabled` | `"bool"` | optional | See provider docs |
| `remote_access` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `remote_access.ec2_ssh_key` | `"string"` | optional | See provider docs |
| `remote_access.source_security_group_ids` | `["set","string"]` | optional | See provider docs |
| `scaling_config` | nested block | list; min=1; max=1 | Consult provider docs for interactions |
| `scaling_config.desired_size` | `"number"` | required | See provider docs |
| `scaling_config.max_size` | `"number"` | required | See provider docs |
| `scaling_config.min_size` | `"number"` | required | See provider docs |
| `taint` | nested block | set; min=0; max=50 | Consult provider docs for interactions |
| `taint.effect` | `"string"` | required | See provider docs |
| `taint.key` | `"string"` | required | See provider docs |
| `taint.value` | `"string"` | optional | See provider docs |
| `timeouts` | nested block | single; min=0; max=unspecified | Consult provider docs for interactions |
| `timeouts.create` | `"string"` | optional | See provider docs |
| `timeouts.delete` | `"string"` | optional | See provider docs |
| `timeouts.update` | `"string"` | optional | See provider docs |
| `update_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `update_config.max_unavailable` | `"number"` | optional | See provider docs |
| `update_config.max_unavailable_percentage` | `"number"` | optional | See provider docs |
