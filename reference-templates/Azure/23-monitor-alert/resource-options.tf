# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# auto_mitigate: "bool" â€” optional.
# description: "string" â€” optional.
# enabled: "bool" â€” optional.
# frequency: "string" â€” optional.
# id: "string" â€” optional, computed/defaultable.
# name: "string" â€” required.
# resource_group_name: "string" â€” required.
# scopes: ["set","string"] â€” required.
# severity: "number" â€” optional.
# tags: ["map","string"] â€” optional.
# target_resource_location: "string" â€” optional, computed/defaultable. The location of the target pluginsdk. Required when using subscription, resource group scope or multiple scopes.
# target_resource_type: "string" â€” optional, computed/defaultable. The resource type (e.g. Microsoft.Compute/virtualMachines) of the target pluginsdk. Required when using subscription, resource group scope or multiple scopes.
# window_size: "string" â€” optional.
# action { ... } â€” nested block (set; min=0; max=unspecified)
# action.action_group_id: "string" â€” required.
# action.webhook_properties: ["map","string"] â€” optional.
# application_insights_web_test_location_availability_criteria { ... } â€” nested block (list; min=0; max=1)
# application_insights_web_test_location_availability_criteria.component_id: "string" â€” required.
# application_insights_web_test_location_availability_criteria.failed_location_count: "number" â€” required.
# application_insights_web_test_location_availability_criteria.web_test_id: "string" â€” required.
# criteria { ... } â€” nested block (list; min=0; max=unspecified)
# criteria.aggregation: "string" â€” required.
# criteria.metric_name: "string" â€” required.
# criteria.metric_namespace: "string" â€” required.
# criteria.operator: "string" â€” required.
# criteria.skip_metric_validation: "bool" â€” optional.
# criteria.threshold: "number" â€” required.
# criteria.dimension { ... } â€” nested block (list; min=0; max=unspecified)
# criteria.dimension.name: "string" â€” required.
# criteria.dimension.operator: "string" â€” required.
# criteria.dimension.values: ["list","string"] â€” required.
# dynamic_criteria { ... } â€” nested block (list; min=0; max=1)
# dynamic_criteria.aggregation: "string" â€” required.
# dynamic_criteria.alert_sensitivity: "string" â€” required.
# dynamic_criteria.evaluation_failure_count: "number" â€” optional.
# dynamic_criteria.evaluation_total_count: "number" â€” optional.
# dynamic_criteria.ignore_data_before: "string" â€” optional.
# dynamic_criteria.metric_name: "string" â€” required.
# dynamic_criteria.metric_namespace: "string" â€” required.
# dynamic_criteria.operator: "string" â€” required.
# dynamic_criteria.skip_metric_validation: "bool" â€” optional.
# dynamic_criteria.dimension { ... } â€” nested block (list; min=0; max=unspecified)
# dynamic_criteria.dimension.name: "string" â€” required.
# dynamic_criteria.dimension.operator: "string" â€” required.
# dynamic_criteria.dimension.values: ["list","string"] â€” required.
# timeouts { ... } â€” nested block (single; min=0; max=unspecified)
# timeouts.create: "string" â€” optional.
# timeouts.delete: "string" â€” optional.
# timeouts.read: "string" â€” optional.
# timeouts.update: "string" â€” optional.
