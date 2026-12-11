# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# arn: "string" â€” computed-only.
# bootstrap_self_managed_addons: "bool" â€” optional.
# certificate_authority: ["list",["object",{"data":"string"}]] â€” computed-only.
# cluster_id: "string" â€” computed-only.
# created_at: "string" â€” computed-only.
# enabled_cluster_log_types: ["set","string"] â€” optional.
# endpoint: "string" â€” computed-only.
# force_update_version: "bool" â€” optional.
# id: "string" â€” optional, computed/defaultable.
# identity: ["list",["object",{"oidc":["list",["object",{"issuer":"string"}]]}]] â€” computed-only.
# name: "string" â€” required.
# platform_version: "string" â€” computed-only.
# role_arn: "string" â€” required.
# status: "string" â€” computed-only.
# tags: ["map","string"] â€” optional.
# tags_all: ["map","string"] â€” optional, computed/defaultable.
# version: "string" â€” optional, computed/defaultable.
# access_config { ... } â€” nested block (list; min=0; max=1)
# access_config.authentication_mode: "string" â€” optional, computed/defaultable.
# access_config.bootstrap_cluster_creator_admin_permissions: "bool" â€” optional.
# compute_config { ... } â€” nested block (list; min=0; max=1)
# compute_config.enabled: "bool" â€” optional.
# compute_config.node_pools: ["set","string"] â€” optional.
# compute_config.node_role_arn: "string" â€” optional.
# encryption_config { ... } â€” nested block (list; min=0; max=1)
# encryption_config.resources: ["set","string"] â€” required.
# encryption_config.provider { ... } â€” nested block (list; min=1; max=1)
# encryption_config.provider.key_arn: "string" â€” required.
# kubernetes_network_config { ... } â€” nested block (list; min=0; max=1)
# kubernetes_network_config.ip_family: "string" â€” optional, computed/defaultable.
# kubernetes_network_config.service_ipv4_cidr: "string" â€” optional, computed/defaultable.
# kubernetes_network_config.service_ipv6_cidr: "string" â€” computed-only.
# kubernetes_network_config.elastic_load_balancing { ... } â€” nested block (list; min=0; max=1)
# kubernetes_network_config.elastic_load_balancing.enabled: "bool" â€” optional.
# outpost_config { ... } â€” nested block (list; min=0; max=1)
# outpost_config.control_plane_instance_type: "string" â€” required.
# outpost_config.outpost_arns: ["set","string"] â€” required.
# outpost_config.control_plane_placement { ... } â€” nested block (list; min=0; max=1)
# outpost_config.control_plane_placement.group_name: "string" â€” required.
# remote_network_config { ... } â€” nested block (list; min=0; max=1)
# remote_network_config.remote_node_networks { ... } â€” nested block (list; min=1; max=1)
# remote_network_config.remote_node_networks.cidrs: ["set","string"] â€” optional.
# remote_network_config.remote_pod_networks { ... } â€” nested block (list; min=0; max=1)
# remote_network_config.remote_pod_networks.cidrs: ["set","string"] â€” optional.
# storage_config { ... } â€” nested block (list; min=0; max=1)
# storage_config.block_storage { ... } â€” nested block (list; min=0; max=1)
# storage_config.block_storage.enabled: "bool" â€” optional.
# timeouts { ... } â€” nested block (single; min=0; max=unspecified)
# timeouts.create: "string" â€” optional.
# timeouts.delete: "string" â€” optional.
# timeouts.update: "string" â€” optional.
# upgrade_policy { ... } â€” nested block (list; min=0; max=1)
# upgrade_policy.support_type: "string" â€” optional, computed/defaultable.
# vpc_config { ... } â€” nested block (list; min=1; max=1)
# vpc_config.cluster_security_group_id: "string" â€” computed-only.
# vpc_config.endpoint_private_access: "bool" â€” optional.
# vpc_config.endpoint_public_access: "bool" â€” optional.
# vpc_config.public_access_cidrs: ["set","string"] â€” optional, computed/defaultable.
# vpc_config.security_group_ids: ["set","string"] â€” optional.
# vpc_config.subnet_ids: ["set","string"] â€” required.
# vpc_config.vpc_id: "string" â€” computed-only.
# zonal_shift_config { ... } â€” nested block (list; min=0; max=1)
# zonal_shift_config.enabled: "bool" â€” optional.
