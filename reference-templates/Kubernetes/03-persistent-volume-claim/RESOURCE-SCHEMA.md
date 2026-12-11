# kubernetes_persistent_volume_claim_v1: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `wait_until_bound` | `"bool"` | optional | Whether to wait for the claim to reach `Bound` state (to find volume in which to claim the space) |
| `metadata` | nested block | list; min=1; max=1 | Consult provider docs for interactions |
| `metadata.annotations` | `["map","string"]` | optional | An unstructured key value map stored with the persistent volume claim that may be used to store arbitrary metadata. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/annotations/ |
| `metadata.generate_name` | `"string"` | optional | Prefix, used by the server, to generate a unique name ONLY IF the `name` field has not been provided. This value will also be combined with a unique suffix. More info: https://github.com/kubernetes/community/blob/master/contributors/devel/sig-architecture/api-conventions.md#idempotency |
| `metadata.generation` | `"number"` | computed-only | A sequence number representing a specific generation of the desired state. |
| `metadata.labels` | `["map","string"]` | optional | Map of string keys and values that can be used to organize and categorize (scope and select) the persistent volume claim. May match selectors of replication controllers and services. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/labels/ |
| `metadata.name` | `"string"` | optional, computed/defaultable | Name of the persistent volume claim, must be unique. Cannot be updated. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names |
| `metadata.namespace` | `"string"` | optional | Namespace defines the space within which name of the persistent volume claim must be unique. |
| `metadata.resource_version` | `"string"` | computed-only | An opaque value that represents the internal version of this persistent volume claim that can be used by clients to determine when persistent volume claim has changed. More info: https://github.com/kubernetes/community/blob/master/contributors/devel/sig-architecture/api-conventions.md#concurrency-control-and-consistency |
| `metadata.uid` | `"string"` | computed-only | The unique in time and space value for this persistent volume claim. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#uids |
| `spec` | nested block | list; min=1; max=1 | Consult provider docs for interactions |
| `spec.access_modes` | `["set","string"]` | required | A set of the desired access modes the volume should have. More info: https://kubernetes.io/docs/concepts/storage/persistent-volumes#access-modes |
| `spec.storage_class_name` | `"string"` | optional, computed/defaultable | Name of the storage class requested by the claim |
| `spec.volume_mode` | `"string"` | optional, computed/defaultable | Defines what type of volume is required by the claim. |
| `spec.volume_name` | `"string"` | optional, computed/defaultable | The binding reference to the PersistentVolume backing this claim. |
| `spec.resources` | nested block | list; min=1; max=1 | Consult provider docs for interactions |
| `spec.resources.limits` | `["map","string"]` | optional | Map describing the maximum amount of compute resources allowed. More info: https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/ |
| `spec.resources.requests` | `["map","string"]` | optional | Map describing the minimum amount of compute resources required. If this is omitted for a container, it defaults to `limits` if that is explicitly specified, otherwise to an implementation-defined value. More info: https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/ |
| `spec.selector` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `spec.selector.match_labels` | `["map","string"]` | optional | A map of {key,value} pairs. A single {key,value} in the matchLabels map is equivalent to an element of `match_expressions`, whose key field is "key", the operator is "In", and the values array contains only "value". The requirements are ANDed. |
| `spec.selector.match_expressions` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `spec.selector.match_expressions.key` | `"string"` | optional | The label key that the selector applies to. |
| `spec.selector.match_expressions.operator` | `"string"` | optional | A key's relationship to a set of values. Valid operators ard `In`, `NotIn`, `Exists` and `DoesNotExist`. |
| `spec.selector.match_expressions.values` | `["set","string"]` | optional | An array of string values. If the operator is `In` or `NotIn`, the values array must be non-empty. If the operator is `Exists` or `DoesNotExist`, the values array must be empty. This array is replaced during a strategic merge patch. |
| `timeouts` | nested block | single; min=0; max=unspecified | Consult provider docs for interactions |
| `timeouts.create` | `"string"` | optional | See provider docs |
