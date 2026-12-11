# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# ami_type: "string" â€” optional, computed/defaultable.
# arn: "string" â€” computed-only.
# capacity_type: "string" â€” optional, computed/defaultable.
# cluster_name: "string" â€” required.
# disk_size: "number" â€” optional, computed/defaultable.
# force_update_version: "bool" â€” optional.
# id: "string" â€” optional, computed/defaultable.
# instance_types: ["list","string"] â€” optional, computed/defaultable.
# labels: ["map","string"] â€” optional.
# node_group_name: "string" â€” optional, computed/defaultable.
# node_group_name_prefix: "string" â€” optional, computed/defaultable.
# node_role_arn: "string" â€” required.
# release_version: "string" â€” optional, computed/defaultable.
# resources: ["list",["object",{"autoscaling_groups":["list",["object",{"name":"string"}]],"remote_access_security_group_id":"string"}]] â€” computed-only.
# status: "string" â€” computed-only.
# subnet_ids: ["set","string"] â€” required.
# tags: ["map","string"] â€” optional.
# tags_all: ["map","string"] â€” optional, computed/defaultable.
# version: "string" â€” optional, computed/defaultable.
# launch_template { ... } â€” nested block (list; min=0; max=1)
# launch_template.id: "string" â€” optional, computed/defaultable.
# launch_template.name: "string" â€” optional, computed/defaultable.
# launch_template.version: "string" â€” required.
# node_repair_config { ... } â€” nested block (list; min=0; max=1)
# node_repair_config.enabled: "bool" â€” optional.
# remote_access { ... } â€” nested block (list; min=0; max=1)
# remote_access.ec2_ssh_key: "string" â€” optional.
# remote_access.source_security_group_ids: ["set","string"] â€” optional.
# scaling_config { ... } â€” nested block (list; min=1; max=1)
# scaling_config.desired_size: "number" â€” required.
# scaling_config.max_size: "number" â€” required.
# scaling_config.min_size: "number" â€” required.
# taint { ... } â€” nested block (set; min=0; max=50)
# taint.effect: "string" â€” required.
# taint.key: "string" â€” required.
# taint.value: "string" â€” optional.
# timeouts { ... } â€” nested block (single; min=0; max=unspecified)
# timeouts.create: "string" â€” optional.
# timeouts.delete: "string" â€” optional.
# timeouts.update: "string" â€” optional.
# update_config { ... } â€” nested block (list; min=0; max=1)
# update_config.max_unavailable: "number" â€” optional.
# update_config.max_unavailable_percentage: "number" â€” optional.
