# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# id: "string" â€” optional, computed/defaultable.
# wait_until_bound: "bool" â€” optional. Whether to wait for the claim to reach `Bound` state (to find volume in which to claim the space)
# metadata { ... } â€” nested block (list; min=1; max=1)
# metadata.annotations: ["map","string"] â€” optional. An unstructured key value map stored with the persistent volume claim that may be used to store arbitrary metadata. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/annotations/
# metadata.generate_name: "string" â€” optional. Prefix, used by the server, to generate a unique name ONLY IF the `name` field has not been provided. This value will also be combined with a unique suffix. More info: https://github.com/kubernetes/community/blob/master/contributors/devel/sig-architecture/api-conventions.md#idempotency
# metadata.generation: "number" â€” computed-only. A sequence number representing a specific generation of the desired state.
# metadata.labels: ["map","string"] â€” optional. Map of string keys and values that can be used to organize and categorize (scope and select) the persistent volume claim. May match selectors of replication controllers and services. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/labels/
# metadata.name: "string" â€” optional, computed/defaultable. Name of the persistent volume claim, must be unique. Cannot be updated. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
# metadata.namespace: "string" â€” optional. Namespace defines the space within which name of the persistent volume claim must be unique.
# metadata.resource_version: "string" â€” computed-only. An opaque value that represents the internal version of this persistent volume claim that can be used by clients to determine when persistent volume claim has changed. More info: https://github.com/kubernetes/community/blob/master/contributors/devel/sig-architecture/api-conventions.md#concurrency-control-and-consistency
# metadata.uid: "string" â€” computed-only. The unique in time and space value for this persistent volume claim. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#uids
# spec { ... } â€” nested block (list; min=1; max=1)
# spec.access_modes: ["set","string"] â€” required. A set of the desired access modes the volume should have. More info: https://kubernetes.io/docs/concepts/storage/persistent-volumes#access-modes
# spec.storage_class_name: "string" â€” optional, computed/defaultable. Name of the storage class requested by the claim
# spec.volume_mode: "string" â€” optional, computed/defaultable. Defines what type of volume is required by the claim.
# spec.volume_name: "string" â€” optional, computed/defaultable. The binding reference to the PersistentVolume backing this claim.
# spec.resources { ... } â€” nested block (list; min=1; max=1)
# spec.resources.limits: ["map","string"] â€” optional. Map describing the maximum amount of compute resources allowed. More info: https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/
# spec.resources.requests: ["map","string"] â€” optional. Map describing the minimum amount of compute resources required. If this is omitted for a container, it defaults to `limits` if that is explicitly specified, otherwise to an implementation-defined value. More info: https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/
# spec.selector { ... } â€” nested block (list; min=0; max=1)
# spec.selector.match_labels: ["map","string"] â€” optional. A map of {key,value} pairs. A single {key,value} in the matchLabels map is equivalent to an element of `match_expressions`, whose key field is "key", the operator is "In", and the values array contains only "value". The requirements are ANDed.
# spec.selector.match_expressions { ... } â€” nested block (list; min=0; max=unspecified)
# spec.selector.match_expressions.key: "string" â€” optional. The label key that the selector applies to.
# spec.selector.match_expressions.operator: "string" â€” optional. A key's relationship to a set of values. Valid operators ard `In`, `NotIn`, `Exists` and `DoesNotExist`.
# spec.selector.match_expressions.values: ["set","string"] â€” optional. An array of string values. If the operator is `In` or `NotIn`, the values array must be non-empty. If the operator is `Exists` or `DoesNotExist`, the values array must be empty. This array is replaced during a strategic merge patch.
# timeouts { ... } â€” nested block (single; min=0; max=unspecified)
# timeouts.create: "string" â€” optional.
