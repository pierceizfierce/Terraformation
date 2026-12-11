# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# id: "string" â€” optional, computed/defaultable.
# metadata { ... } â€” nested block (list; min=1; max=1)
# metadata.annotations: ["map","string"] â€” optional. An unstructured key value map stored with the horizontal pod autoscaler that may be used to store arbitrary metadata. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/annotations/
# metadata.generate_name: "string" â€” optional. Prefix, used by the server, to generate a unique name ONLY IF the `name` field has not been provided. This value will also be combined with a unique suffix. More info: https://github.com/kubernetes/community/blob/master/contributors/devel/sig-architecture/api-conventions.md#idempotency
# metadata.generation: "number" â€” computed-only. A sequence number representing a specific generation of the desired state.
# metadata.labels: ["map","string"] â€” optional. Map of string keys and values that can be used to organize and categorize (scope and select) the horizontal pod autoscaler. May match selectors of replication controllers and services. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/labels/
# metadata.name: "string" â€” optional, computed/defaultable. Name of the horizontal pod autoscaler, must be unique. Cannot be updated. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
# metadata.namespace: "string" â€” optional. Namespace defines the space within which name of the horizontal pod autoscaler must be unique.
# metadata.resource_version: "string" â€” computed-only. An opaque value that represents the internal version of this horizontal pod autoscaler that can be used by clients to determine when horizontal pod autoscaler has changed. More info: https://github.com/kubernetes/community/blob/master/contributors/devel/sig-architecture/api-conventions.md#concurrency-control-and-consistency
# metadata.uid: "string" â€” computed-only. The unique in time and space value for this horizontal pod autoscaler. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#uids
# spec { ... } â€” nested block (list; min=1; max=1)
# spec.max_replicas: "number" â€” required. Upper limit for the number of pods that can be set by the autoscaler.
# spec.min_replicas: "number" â€” optional. Lower limit for the number of pods that can be set by the autoscaler, defaults to `1`.
# spec.target_cpu_utilization_percentage: "number" â€” optional, computed/defaultable. Target average CPU utilization (represented as a percentage of requested CPU) over all the pods. If not specified the default autoscaling policy will be used.
# spec.behavior { ... } â€” nested block (list; min=0; max=1)
# spec.behavior.scale_down { ... } â€” nested block (list; min=0; max=unspecified)
# spec.behavior.scale_down.select_policy: "string" â€” optional. Used to specify which policy should be used. If not set, the default value Max is used.
# spec.behavior.scale_down.stabilization_window_seconds: "number" â€” optional. Number of seconds for which past recommendations should be considered while scaling up or scaling down. This value must be greater than or equal to zero and less than or equal to 3600 (one hour). If not set, use the default values: - For scale up: 0 (i.e. no stabilization is done). - For scale down: 300 (i.e. the stabilization window is 300 seconds long).
# spec.behavior.scale_down.policy { ... } â€” nested block (list; min=1; max=unspecified)
# spec.behavior.scale_down.policy.period_seconds: "number" â€” required. Period specifies the window of time for which the policy should hold true. PeriodSeconds must be greater than zero and less than or equal to 1800 (30 min).
# spec.behavior.scale_down.policy.type: "string" â€” required. Type is used to specify the scaling policy: Percent or Pods
# spec.behavior.scale_down.policy.value: "number" â€” required. Value contains the amount of change which is permitted by the policy. It must be greater than zero.
# spec.behavior.scale_up { ... } â€” nested block (list; min=0; max=unspecified)
# spec.behavior.scale_up.select_policy: "string" â€” optional. Used to specify which policy should be used. If not set, the default value Max is used.
# spec.behavior.scale_up.stabilization_window_seconds: "number" â€” optional. Number of seconds for which past recommendations should be considered while scaling up or scaling down. This value must be greater than or equal to zero and less than or equal to 3600 (one hour). If not set, use the default values: - For scale up: 0 (i.e. no stabilization is done). - For scale down: 300 (i.e. the stabilization window is 300 seconds long).
# spec.behavior.scale_up.policy { ... } â€” nested block (list; min=1; max=unspecified)
# spec.behavior.scale_up.policy.period_seconds: "number" â€” required. Period specifies the window of time for which the policy should hold true. PeriodSeconds must be greater than zero and less than or equal to 1800 (30 min).
# spec.behavior.scale_up.policy.type: "string" â€” required. Type is used to specify the scaling policy: Percent or Pods
# spec.behavior.scale_up.policy.value: "number" â€” required. Value contains the amount of change which is permitted by the policy. It must be greater than zero.
# spec.metric { ... } â€” nested block (list; min=0; max=unspecified)
# spec.metric.type: "string" â€” required. type is the type of metric source. It should be one of "ContainerResource", "External", "Object", "Pods" or "Resource", each mapping to a matching field in the object. Note: "ContainerResource" type is available on when the feature-gate HPAContainerMetrics is enabled
# spec.metric.container_resource { ... } â€” nested block (list; min=0; max=1)
# spec.metric.container_resource.container: "string" â€” required. name of the container in the pods of the scaling target
# spec.metric.container_resource.name: "string" â€” required. name of the resource in question
# spec.metric.container_resource.target { ... } â€” nested block (list; min=0; max=1)
# spec.metric.container_resource.target.average_utilization: "number" â€” optional. averageUtilization is the target value of the average of the resource metric across all relevant pods, represented as a percentage of the requested value of the resource for the pods. Currently only valid for Resource metric source type
# spec.metric.container_resource.target.average_value: "string" â€” optional. averageValue is the target value of the average of the metric across all relevant pods (as a quantity)
# spec.metric.container_resource.target.type: "string" â€” required. type represents whether the metric type is Utilization, Value, or AverageValue
# spec.metric.container_resource.target.value: "string" â€” optional. value is the target value of the metric (as a quantity).
# spec.metric.external { ... } â€” nested block (list; min=0; max=1)
# spec.metric.external.metric { ... } â€” nested block (list; min=1; max=1)
# spec.metric.external.metric.name: "string" â€” required. name is the name of the given metric
# spec.metric.external.metric.selector { ... } â€” nested block (list; min=0; max=unspecified)
# spec.metric.external.metric.selector.match_labels: ["map","string"] â€” optional. A map of {key,value} pairs. A single {key,value} in the matchLabels map is equivalent to an element of `match_expressions`, whose key field is "key", the operator is "In", and the values array contains only "value". The requirements are ANDed.
# spec.metric.external.metric.selector.match_expressions { ... } â€” nested block (list; min=0; max=unspecified)
# spec.metric.external.metric.selector.match_expressions.key: "string" â€” optional. The label key that the selector applies to.
# spec.metric.external.metric.selector.match_expressions.operator: "string" â€” optional. A key's relationship to a set of values. Valid operators ard `In`, `NotIn`, `Exists` and `DoesNotExist`.
# spec.metric.external.metric.selector.match_expressions.values: ["set","string"] â€” optional. An array of string values. If the operator is `In` or `NotIn`, the values array must be non-empty. If the operator is `Exists` or `DoesNotExist`, the values array must be empty. This array is replaced during a strategic merge patch.
# spec.metric.external.target { ... } â€” nested block (list; min=0; max=1)
# spec.metric.external.target.average_utilization: "number" â€” optional. averageUtilization is the target value of the average of the resource metric across all relevant pods, represented as a percentage of the requested value of the resource for the pods. Currently only valid for Resource metric source type
# spec.metric.external.target.average_value: "string" â€” optional. averageValue is the target value of the average of the metric across all relevant pods (as a quantity)
# spec.metric.external.target.type: "string" â€” required. type represents whether the metric type is Utilization, Value, or AverageValue
# spec.metric.external.target.value: "string" â€” optional. value is the target value of the metric (as a quantity).
# spec.metric.object { ... } â€” nested block (list; min=0; max=1)
# spec.metric.object.described_object { ... } â€” nested block (list; min=1; max=1)
# spec.metric.object.described_object.api_version: "string" â€” required. API version of the referent
# spec.metric.object.described_object.kind: "string" â€” required. Kind of the referent; More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds
# spec.metric.object.described_object.name: "string" â€” required. Name of the referent; More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
# spec.metric.object.metric { ... } â€” nested block (list; min=1; max=1)
# spec.metric.object.metric.name: "string" â€” required. name is the name of the given metric
# spec.metric.object.metric.selector { ... } â€” nested block (list; min=0; max=unspecified)
# spec.metric.object.metric.selector.match_labels: ["map","string"] â€” optional. A map of {key,value} pairs. A single {key,value} in the matchLabels map is equivalent to an element of `match_expressions`, whose key field is "key", the operator is "In", and the values array contains only "value". The requirements are ANDed.
# spec.metric.object.metric.selector.match_expressions { ... } â€” nested block (list; min=0; max=unspecified)
# spec.metric.object.metric.selector.match_expressions.key: "string" â€” optional. The label key that the selector applies to.
# spec.metric.object.metric.selector.match_expressions.operator: "string" â€” optional. A key's relationship to a set of values. Valid operators ard `In`, `NotIn`, `Exists` and `DoesNotExist`.
# spec.metric.object.metric.selector.match_expressions.values: ["set","string"] â€” optional. An array of string values. If the operator is `In` or `NotIn`, the values array must be non-empty. If the operator is `Exists` or `DoesNotExist`, the values array must be empty. This array is replaced during a strategic merge patch.
# spec.metric.object.target { ... } â€” nested block (list; min=0; max=1)
# spec.metric.object.target.average_utilization: "number" â€” optional. averageUtilization is the target value of the average of the resource metric across all relevant pods, represented as a percentage of the requested value of the resource for the pods. Currently only valid for Resource metric source type
# spec.metric.object.target.average_value: "string" â€” optional. averageValue is the target value of the average of the metric across all relevant pods (as a quantity)
# spec.metric.object.target.type: "string" â€” required. type represents whether the metric type is Utilization, Value, or AverageValue
# spec.metric.object.target.value: "string" â€” optional. value is the target value of the metric (as a quantity).
# spec.metric.pods { ... } â€” nested block (list; min=0; max=1)
# spec.metric.pods.metric { ... } â€” nested block (list; min=1; max=1)
# spec.metric.pods.metric.name: "string" â€” required. name is the name of the given metric
# spec.metric.pods.metric.selector { ... } â€” nested block (list; min=0; max=unspecified)
# spec.metric.pods.metric.selector.match_labels: ["map","string"] â€” optional. A map of {key,value} pairs. A single {key,value} in the matchLabels map is equivalent to an element of `match_expressions`, whose key field is "key", the operator is "In", and the values array contains only "value". The requirements are ANDed.
# spec.metric.pods.metric.selector.match_expressions { ... } â€” nested block (list; min=0; max=unspecified)
# spec.metric.pods.metric.selector.match_expressions.key: "string" â€” optional. The label key that the selector applies to.
# spec.metric.pods.metric.selector.match_expressions.operator: "string" â€” optional. A key's relationship to a set of values. Valid operators ard `In`, `NotIn`, `Exists` and `DoesNotExist`.
# spec.metric.pods.metric.selector.match_expressions.values: ["set","string"] â€” optional. An array of string values. If the operator is `In` or `NotIn`, the values array must be non-empty. If the operator is `Exists` or `DoesNotExist`, the values array must be empty. This array is replaced during a strategic merge patch.
# spec.metric.pods.target { ... } â€” nested block (list; min=0; max=1)
# spec.metric.pods.target.average_utilization: "number" â€” optional. averageUtilization is the target value of the average of the resource metric across all relevant pods, represented as a percentage of the requested value of the resource for the pods. Currently only valid for Resource metric source type
# spec.metric.pods.target.average_value: "string" â€” optional. averageValue is the target value of the average of the metric across all relevant pods (as a quantity)
# spec.metric.pods.target.type: "string" â€” required. type represents whether the metric type is Utilization, Value, or AverageValue
# spec.metric.pods.target.value: "string" â€” optional. value is the target value of the metric (as a quantity).
# spec.metric.resource { ... } â€” nested block (list; min=0; max=1)
# spec.metric.resource.name: "string" â€” required. name is the name of the resource in question.
# spec.metric.resource.target { ... } â€” nested block (list; min=0; max=1)
# spec.metric.resource.target.average_utilization: "number" â€” optional. averageUtilization is the target value of the average of the resource metric across all relevant pods, represented as a percentage of the requested value of the resource for the pods. Currently only valid for Resource metric source type
# spec.metric.resource.target.average_value: "string" â€” optional. averageValue is the target value of the average of the metric across all relevant pods (as a quantity)
# spec.metric.resource.target.type: "string" â€” required. type represents whether the metric type is Utilization, Value, or AverageValue
# spec.metric.resource.target.value: "string" â€” optional. value is the target value of the metric (as a quantity).
# spec.scale_target_ref { ... } â€” nested block (list; min=1; max=1)
# spec.scale_target_ref.api_version: "string" â€” optional. API version of the referent
# spec.scale_target_ref.kind: "string" â€” required. Kind of the referent. e.g. `ReplicationController`. More info: http://releases.k8s.io/HEAD/docs/devel/api-conventions.md#types-kinds
# spec.scale_target_ref.name: "string" â€” required. Name of the referent. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
