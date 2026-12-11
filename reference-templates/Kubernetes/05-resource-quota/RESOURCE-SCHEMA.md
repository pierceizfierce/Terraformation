# kubernetes_resource_quota_v1: full pinned provider schema

Generated from `terraform providers schema -json` using the pinned provider in `versions.tf`. This enumerates the exposed attributes and nested blocks, not cross-field conflicts or cloud-side restrictions. Consult linked provider docs before making changes. Computed-only fields are outputs, never inputs.

| Argument path | Type | Requirement | Description |
|---|---|---|---|
| `id` | `"string"` | optional, computed/defaultable | See provider docs |
| `metadata` | nested block | list; min=1; max=1 | Consult provider docs for interactions |
| `metadata.annotations` | `["map","string"]` | optional | An unstructured key value map stored with the resource quota that may be used to store arbitrary metadata. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/annotations/ |
| `metadata.generate_name` | `"string"` | optional | Prefix, used by the server, to generate a unique name ONLY IF the `name` field has not been provided. This value will also be combined with a unique suffix. More info: https://github.com/kubernetes/community/blob/master/contributors/devel/sig-architecture/api-conventions.md#idempotency |
| `metadata.generation` | `"number"` | computed-only | A sequence number representing a specific generation of the desired state. |
| `metadata.labels` | `["map","string"]` | optional | Map of string keys and values that can be used to organize and categorize (scope and select) the resource quota. May match selectors of replication controllers and services. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/labels/ |
| `metadata.name` | `"string"` | optional, computed/defaultable | Name of the resource quota, must be unique. Cannot be updated. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names |
| `metadata.namespace` | `"string"` | optional | Namespace defines the space within which name of the resource quota must be unique. |
| `metadata.resource_version` | `"string"` | computed-only | An opaque value that represents the internal version of this resource quota that can be used by clients to determine when resource quota has changed. More info: https://github.com/kubernetes/community/blob/master/contributors/devel/sig-architecture/api-conventions.md#concurrency-control-and-consistency |
| `metadata.uid` | `"string"` | computed-only | The unique in time and space value for this resource quota. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#uids |
| `spec` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `spec.hard` | `["map","string"]` | optional | The set of desired hard limits for each named resource. More info: http://releases.k8s.io/HEAD/docs/design/admission_control_resource_quota.md#admissioncontrol-plugin-resourcequota |
| `spec.scopes` | `["set","string"]` | optional | A collection of filters that must match each object tracked by a quota. If not specified, the quota matches all objects. |
| `spec.scope_selector` | nested block | list; min=0; max=1 | Consult provider docs for interactions |
| `spec.scope_selector.match_expression` | nested block | list; min=0; max=unspecified | Consult provider docs for interactions |
| `spec.scope_selector.match_expression.operator` | `"string"` | required | Represents a scope's relationship to a set of values. |
| `spec.scope_selector.match_expression.scope_name` | `"string"` | required | The name of the scope that the selector applies to. |
| `spec.scope_selector.match_expression.values` | `["set","string"]` | optional | A list of scope selector requirements by scope of the resources. |
| `timeouts` | nested block | single; min=0; max=unspecified | Consult provider docs for interactions |
| `timeouts.create` | `"string"` | optional | See provider docs |
| `timeouts.update` | `"string"` | optional | See provider docs |
