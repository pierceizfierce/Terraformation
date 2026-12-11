# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# enabled: "bool" â€” required.
# id: "string" â€” optional, computed/defaultable.
# location: "string" â€” optional, computed/defaultable.
# name: "string" â€” required.
# network_security_group_id: "string" â€” optional, computed/defaultable, deprecated.
# network_watcher_name: "string" â€” required.
# resource_group_name: "string" â€” required.
# storage_account_id: "string" â€” required.
# tags: ["map","string"] â€” optional.
# target_resource_id: "string" â€” optional, computed/defaultable.
# version: "number" â€” optional.
# retention_policy { ... } â€” nested block (list; min=1; max=1)
# retention_policy.days: "number" â€” required.
# retention_policy.enabled: "bool" â€” required.
# timeouts { ... } â€” nested block (single; min=0; max=unspecified)
# timeouts.create: "string" â€” optional.
# timeouts.delete: "string" â€” optional.
# timeouts.read: "string" â€” optional.
# timeouts.update: "string" â€” optional.
# traffic_analytics { ... } â€” nested block (list; min=0; max=1)
# traffic_analytics.enabled: "bool" â€” required.
# traffic_analytics.interval_in_minutes: "number" â€” optional.
# traffic_analytics.workspace_id: "string" â€” required.
# traffic_analytics.workspace_region: "string" â€” required.
# traffic_analytics.workspace_resource_id: "string" â€” required.
