# aws_eks_cluster: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `arn` | `"string"` | computed-only | See provider docs |
| `bootstrap_self_managed_addons` | `"bool"` | optional | See provider docs |
| `certificate_authority` | `["list",["object",{"data":"string"}]]` | computed-only | See provider docs |
| `cluster_id` | `"string"` | computed-only | See provider docs |
| `created_at` | `"string"` | computed-only | See provider docs |
| `enabled_cluster_log_types` | `["set","string"]` | optional | See provider docs |
| `endpoint` | `"string"` | computed-only | See provider docs |
| `force_update_version` | `"bool"` | optional | See provider docs |
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `identity` | `["list",["object",{"oidc":["list",["object",{"issuer":"string"}]]}]]` | computed-only | See provider docs |
| `name` | `"string"` | required | See provider docs |
| `platform_version` | `"string"` | computed-only | See provider docs |
| `role_arn` | `"string"` | required | See provider docs |
| `status` | `"string"` | computed-only | See provider docs |
| `tags` | `["map","string"]` | optional | See provider docs |
| `tags_all` | `["map","string"]` | optional, computed/defaultable | See provider docs |
| `version` | `"string"` | optional, computed/defaultable | See provider docs |
| `access_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `access_config.authentication_mode` | `"string"` | optional, computed/defaultable | See provider docs |
| `access_config.bootstrap_cluster_creator_admin_permissions` | `"bool"` | optional | See provider docs |
| `compute_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `compute_config.enabled` | `"bool"` | optional | See provider docs |
| `compute_config.node_pools` | `["set","string"]` | optional | See provider docs |
| `compute_config.node_role_arn` | `"string"` | optional | See provider docs |
| `encryption_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `encryption_config.resources` | `["set","string"]` | required | See provider docs |
| `encryption_config.provider` | nested block | list; min=1; max=1 | Consult provider docs for interactions |
| `encryption_config.provider.key_arn` | `"string"` | required | See provider docs |
| `kubernetes_network_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `kubernetes_network_config.ip_family` | `"string"` | optional, computed/defaultable | See provider docs |
| `kubernetes_network_config.service_ipv4_cidr` | `"string"` | optional, computed/defaultable | See provider docs |
| `kubernetes_network_config.service_ipv6_cidr` | `"string"` | computed-only | See provider docs |
| `kubernetes_network_config.elastic_load_balancing` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `kubernetes_network_config.elastic_load_balancing.enabled` | `"bool"` | optional | See provider docs |
| `outpost_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `outpost_config.control_plane_instance_type` | `"string"` | required | See provider docs |
| `outpost_config.outpost_arns` | `["set","string"]` | required | See provider docs |
| `outpost_config.control_plane_placement` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `outpost_config.control_plane_placement.group_name` | `"string"` | required | See provider docs |
| `remote_network_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `remote_network_config.remote_node_networks` | nested block | list; min=1; max=1 | Consult provider docs for interactions |
| `remote_network_config.remote_node_networks.cidrs` | `["set","string"]` | optional | See provider docs |
| `remote_network_config.remote_pod_networks` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `remote_network_config.remote_pod_networks.cidrs` | `["set","string"]` | optional | See provider docs |
| `storage_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `storage_config.block_storage` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `storage_config.block_storage.enabled` | `"bool"` | optional | See provider docs |
| `timeouts` | nested block | single; min=0; max=unspecified | Consult provider docs for interactions |
| `timeouts.create` | `"string"` | optional | See provider docs |
| `timeouts.delete` | `"string"` | optional | See provider docs |
| `timeouts.update` | `"string"` | optional | See provider docs |
| `upgrade_policy` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `upgrade_policy.support_type` | `"string"` | optional, computed/defaultable | See provider docs |
| `vpc_config` | nested block | list; min=1; max=1 | Consult provider docs for interactions |
| `vpc_config.cluster_security_group_id` | `"string"` | computed-only | See provider docs |
| `vpc_config.endpoint_private_access` | `"bool"` | optional | See provider docs |
| `vpc_config.endpoint_public_access` | `"bool"` | optional | See provider docs |
| `vpc_config.public_access_cidrs` | `["set","string"]` | optional, computed/defaultable | See provider docs |
| `vpc_config.security_group_ids` | `["set","string"]` | optional | See provider docs |
| `vpc_config.subnet_ids` | `["set","string"]` | required | See provider docs |
| `vpc_config.vpc_id` | `"string"` | computed-only | See provider docs |
| `zonal_shift_config` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `zonal_shift_config.enabled` | `"bool"` | optional | See provider docs |
