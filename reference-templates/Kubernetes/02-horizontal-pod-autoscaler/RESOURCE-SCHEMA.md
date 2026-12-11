# kubernetes_horizontal_pod_autoscaler_v2: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `metadata` | nested block | list; min=1; max=1 | Consult provider docs for interactions |
| `metadata.annotations` | `["map","string"]` | optional | An unstructured key value map stored with the horizontal pod autoscaler that may be used to store arbitrary metadata. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/annotations/ |
| `metadata.generate_name` | `"string"` | optional | Prefix, used by the server, to generate a unique name ONLY IF the `name` field has not been provided. This value will also be combined with a unique suffix. More info: https://github.com/kubernetes/community/blob/master/contributors/devel/sig-architecture/api-conventions.md#idempotency |
| `metadata.generation` | `"number"` | computed-only | A sequence number representing a specific generation of the desired state. |
| `metadata.labels` | `["map","string"]` | optional | Map of string keys and values that can be used to organize and categorize (scope and select) the horizontal pod autoscaler. May match selectors of replication controllers and services. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/labels/ |
| `metadata.name` | `"string"` | optional, computed/defaultable | Name of the horizontal pod autoscaler, must be unique. Cannot be updated. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names |
| `metadata.namespace` | `"string"` | optional | Namespace defines the space within which name of the horizontal pod autoscaler must be unique. |
| `metadata.resource_version` | `"string"` | computed-only | An opaque value that represents the internal version of this horizontal pod autoscaler that can be used by clients to determine when horizontal pod autoscaler has changed. More info: https://github.com/kubernetes/community/blob/master/contributors/devel/sig-architecture/api-conventions.md#concurrency-control-and-consistency |
| `metadata.uid` | `"string"` | computed-only | The unique in time and space value for this horizontal pod autoscaler. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#uids |
| `spec` | nested block | list; min=1; max=1 | Consult provider docs for interactions |
| `spec.max_replicas` | `"number"` | required | Upper limit for the number of pods that can be set by the autoscaler. |
| `spec.min_replicas` | `"number"` | optional | Lower limit for the number of pods that can be set by the autoscaler, defaults to `1`. |
| `spec.target_cpu_utilization_percentage` | `"number"` | optional, computed/defaultable | Target average CPU utilization (represented as a percentage of requested CPU) over all the pods. If not specified the default autoscaling policy will be used. |
| `spec.behavior` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `spec.behavior.scale_down` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `spec.behavior.scale_down.select_policy` | `"string"` | optional | Used to specify which policy should be used. If not set, the default value Max is used. |
| `spec.behavior.scale_down.stabilization_window_seconds` | `"number"` | optional | Number of seconds for which past recommendations should be considered while scaling up or scaling down. This value must be greater than or equal to zero and less than or equal to 3600 (one hour). If not set, use the default values: - For scale up: 0 (i.e. no stabilization is done). - For scale down: 300 (i.e. the stabilization window is 300 seconds long). |
| `spec.behavior.scale_down.policy` | nested block | list; min=1; max=unspecified | Consult provider docs for interactions |
| `spec.behavior.scale_down.policy.period_seconds` | `"number"` | required | Period specifies the window of time for which the policy should hold true. PeriodSeconds must be greater than zero and less than or equal to 1800 (30 min). |
| `spec.behavior.scale_down.policy.type` | `"string"` | required | Type is used to specify the scaling policy: Percent or Pods |
| `spec.behavior.scale_down.policy.value` | `"number"` | required | Value contains the amount of change which is permitted by the policy. It must be greater than zero. |
| `spec.behavior.scale_up` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `spec.behavior.scale_up.select_policy` | `"string"` | optional | Used to specify which policy should be used. If not set, the default value Max is used. |
| `spec.behavior.scale_up.stabilization_window_seconds` | `"number"` | optional | Number of seconds for which past recommendations should be considered while scaling up or scaling down. This value must be greater than or equal to zero and less than or equal to 3600 (one hour). If not set, use the default values: - For scale up: 0 (i.e. no stabilization is done). - For scale down: 300 (i.e. the stabilization window is 300 seconds long). |
| `spec.behavior.scale_up.policy` | nested block | list; min=1; max=unspecified | Consult provider docs for interactions |
| `spec.behavior.scale_up.policy.period_seconds` | `"number"` | required | Period specifies the window of time for which the policy should hold true. PeriodSeconds must be greater than zero and less than or equal to 1800 (30 min). |
| `spec.behavior.scale_up.policy.type` | `"string"` | required | Type is used to specify the scaling policy: Percent or Pods |
| `spec.behavior.scale_up.policy.value` | `"number"` | required | Value contains the amount of change which is permitted by the policy. It must be greater than zero. |
| `spec.metric` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `spec.metric.type` | `"string"` | required | type is the type of metric source. It should be one of "ContainerResource", "External", "Object", "Pods" or "Resource", each mapping to a matching field in the object. Note: "ContainerResource" type is available on when the feature-gate HPAContainerMetrics is enabled |
| `spec.metric.container_resource` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `spec.metric.container_resource.container` | `"string"` | required | name of the container in the pods of the scaling target |
| `spec.metric.container_resource.name` | `"string"` | required | name of the resource in question |
| `spec.metric.container_resource.target` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `spec.metric.container_resource.target.average_utilization` | `"number"` | optional | averageUtilization is the target value of the average of the resource metric across all relevant pods, represented as a percentage of the requested value of the resource for the pods. Currently only valid for Resource metric source type |
| `spec.metric.container_resource.target.average_value` | `"string"` | optional | averageValue is the target value of the average of the metric across all relevant pods (as a quantity) |
| `spec.metric.container_resource.target.type` | `"string"` | required | type represents whether the metric type is Utilization, Value, or AverageValue |
| `spec.metric.container_resource.target.value` | `"string"` | optional | value is the target value of the metric (as a quantity). |
| `spec.metric.external` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `spec.metric.external.metric` | nested block | list; min=1; max=1 | Consult provider docs for interactions |
| `spec.metric.external.metric.name` | `"string"` | required | name is the name of the given metric |
| `spec.metric.external.metric.selector` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `spec.metric.external.metric.selector.match_labels` | `["map","string"]` | optional | A map of {key,value} pairs. A single {key,value} in the matchLabels map is equivalent to an element of `match_expressions`, whose key field is "key", the operator is "In", and the values array contains only "value". The requirements are ANDed. |
| `spec.metric.external.metric.selector.match_expressions` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `spec.metric.external.metric.selector.match_expressions.key` | `"string"` | optional | The label key that the selector applies to. |
| `spec.metric.external.metric.selector.match_expressions.operator` | `"string"` | optional | A key's relationship to a set of values. Valid operators ard `In`, `NotIn`, `Exists` and `DoesNotExist`. |
| `spec.metric.external.metric.selector.match_expressions.values` | `["set","string"]` | optional | An array of string values. If the operator is `In` or `NotIn`, the values array must be non-empty. If the operator is `Exists` or `DoesNotExist`, the values array must be empty. This array is replaced during a strategic merge patch. |
| `spec.metric.external.target` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `spec.metric.external.target.average_utilization` | `"number"` | optional | averageUtilization is the target value of the average of the resource metric across all relevant pods, represented as a percentage of the requested value of the resource for the pods. Currently only valid for Resource metric source type |
| `spec.metric.external.target.average_value` | `"string"` | optional | averageValue is the target value of the average of the metric across all relevant pods (as a quantity) |
| `spec.metric.external.target.type` | `"string"` | required | type represents whether the metric type is Utilization, Value, or AverageValue |
| `spec.metric.external.target.value` | `"string"` | optional | value is the target value of the metric (as a quantity). |
| `spec.metric.object` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `spec.metric.object.described_object` | nested block | list; min=1; max=1 | Consult provider docs for interactions |
| `spec.metric.object.described_object.api_version` | `"string"` | required | API version of the referent |
| `spec.metric.object.described_object.kind` | `"string"` | required | Kind of the referent; More info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds |
| `spec.metric.object.described_object.name` | `"string"` | required | Name of the referent; More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names |
| `spec.metric.object.metric` | nested block | list; min=1; max=1 | Consult provider docs for interactions |
| `spec.metric.object.metric.name` | `"string"` | required | name is the name of the given metric |
| `spec.metric.object.metric.selector` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `spec.metric.object.metric.selector.match_labels` | `["map","string"]` | optional | A map of {key,value} pairs. A single {key,value} in the matchLabels map is equivalent to an element of `match_expressions`, whose key field is "key", the operator is "In", and the values array contains only "value". The requirements are ANDed. |
| `spec.metric.object.metric.selector.match_expressions` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `spec.metric.object.metric.selector.match_expressions.key` | `"string"` | optional | The label key that the selector applies to. |
| `spec.metric.object.metric.selector.match_expressions.operator` | `"string"` | optional | A key's relationship to a set of values. Valid operators ard `In`, `NotIn`, `Exists` and `DoesNotExist`. |
| `spec.metric.object.metric.selector.match_expressions.values` | `["set","string"]` | optional | An array of string values. If the operator is `In` or `NotIn`, the values array must be non-empty. If the operator is `Exists` or `DoesNotExist`, the values array must be empty. This array is replaced during a strategic merge patch. |
| `spec.metric.object.target` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `spec.metric.object.target.average_utilization` | `"number"` | optional | averageUtilization is the target value of the average of the resource metric across all relevant pods, represented as a percentage of the requested value of the resource for the pods. Currently only valid for Resource metric source type |
| `spec.metric.object.target.average_value` | `"string"` | optional | averageValue is the target value of the average of the metric across all relevant pods (as a quantity) |
| `spec.metric.object.target.type` | `"string"` | required | type represents whether the metric type is Utilization, Value, or AverageValue |
| `spec.metric.object.target.value` | `"string"` | optional | value is the target value of the metric (as a quantity). |
| `spec.metric.pods` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `spec.metric.pods.metric` | nested block | list; min=1; max=1 | Consult provider docs for interactions |
| `spec.metric.pods.metric.name` | `"string"` | required | name is the name of the given metric |
| `spec.metric.pods.metric.selector` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `spec.metric.pods.metric.selector.match_labels` | `["map","string"]` | optional | A map of {key,value} pairs. A single {key,value} in the matchLabels map is equivalent to an element of `match_expressions`, whose key field is "key", the operator is "In", and the values array contains only "value". The requirements are ANDed. |
| `spec.metric.pods.metric.selector.match_expressions` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `spec.metric.pods.metric.selector.match_expressions.key` | `"string"` | optional | The label key that the selector applies to. |
| `spec.metric.pods.metric.selector.match_expressions.operator` | `"string"` | optional | A key's relationship to a set of values. Valid operators ard `In`, `NotIn`, `Exists` and `DoesNotExist`. |
| `spec.metric.pods.metric.selector.match_expressions.values` | `["set","string"]` | optional | An array of string values. If the operator is `In` or `NotIn`, the values array must be non-empty. If the operator is `Exists` or `DoesNotExist`, the values array must be empty. This array is replaced during a strategic merge patch. |
| `spec.metric.pods.target` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `spec.metric.pods.target.average_utilization` | `"number"` | optional | averageUtilization is the target value of the average of the resource metric across all relevant pods, represented as a percentage of the requested value of the resource for the pods. Currently only valid for Resource metric source type |
| `spec.metric.pods.target.average_value` | `"string"` | optional | averageValue is the target value of the average of the metric across all relevant pods (as a quantity) |
| `spec.metric.pods.target.type` | `"string"` | required | type represents whether the metric type is Utilization, Value, or AverageValue |
| `spec.metric.pods.target.value` | `"string"` | optional | value is the target value of the metric (as a quantity). |
| `spec.metric.resource` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `spec.metric.resource.name` | `"string"` | required | name is the name of the resource in question. |
| `spec.metric.resource.target` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `spec.metric.resource.target.average_utilization` | `"number"` | optional | averageUtilization is the target value of the average of the resource metric across all relevant pods, represented as a percentage of the requested value of the resource for the pods. Currently only valid for Resource metric source type |
| `spec.metric.resource.target.average_value` | `"string"` | optional | averageValue is the target value of the average of the metric across all relevant pods (as a quantity) |
| `spec.metric.resource.target.type` | `"string"` | required | type represents whether the metric type is Utilization, Value, or AverageValue |
| `spec.metric.resource.target.value` | `"string"` | optional | value is the target value of the metric (as a quantity). |
| `spec.scale_target_ref` | nested block | list; min=1; max=1 | Consult provider docs for interactions |
| `spec.scale_target_ref.api_version` | `"string"` | optional | API version of the referent |
| `spec.scale_target_ref.kind` | `"string"` | required | Kind of the referent. e.g. `ReplicationController`. More info: http://releases.k8s.io/HEAD/docs/devel/api-conventions.md#types-kinds |
| `spec.scale_target_ref.name` | `"string"` | required | Name of the referent. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names |
