# Native HCL comment-only reference: no resource declarations.
# Copy individual valid inputs to the existing resource ONLY after checking docs.
# Nested paths show where to enter each value, not literal HCL argument names.
# id: "string" â€” optional, computed/defaultable.
# status: ["list",["object",{"load_balancer":["list",["object",{"ingress":["list",["object",{"hostname":"string","ip":"string"}]]}]]}]] â€” computed-only.
# wait_for_load_balancer: "bool" â€” optional. Terraform will wait for the load balancer to have at least 1 endpoint before considering the resource created.
# metadata { ... } â€” nested block (list; min=1; max=1)
# metadata.annotations: ["map","string"] â€” optional. An unstructured key value map stored with the ingress that may be used to store arbitrary metadata. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/annotations/
# metadata.generate_name: "string" â€” optional. Prefix, used by the server, to generate a unique name ONLY IF the `name` field has not been provided. This value will also be combined with a unique suffix. More info: https://github.com/kubernetes/community/blob/master/contributors/devel/sig-architecture/api-conventions.md#idempotency
# metadata.generation: "number" â€” computed-only. A sequence number representing a specific generation of the desired state.
# metadata.labels: ["map","string"] â€” optional. Map of string keys and values that can be used to organize and categorize (scope and select) the ingress. May match selectors of replication controllers and services. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/labels/
# metadata.name: "string" â€” optional, computed/defaultable. Name of the ingress, must be unique. Cannot be updated. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
# metadata.namespace: "string" â€” optional. Namespace defines the space within which name of the ingress must be unique.
# metadata.resource_version: "string" â€” computed-only. An opaque value that represents the internal version of this ingress that can be used by clients to determine when ingress has changed. More info: https://github.com/kubernetes/community/blob/master/contributors/devel/sig-architecture/api-conventions.md#concurrency-control-and-consistency
# metadata.uid: "string" â€” computed-only. The unique in time and space value for this ingress. More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#uids
# spec { ... } â€” nested block (list; min=1; max=1)
# spec.ingress_class_name: "string" â€” optional, computed/defaultable. ingressClassName is the name of an IngressClass cluster resource. Ingress controller implementations use this field to know whether they should be serving this Ingress resource, by a transitive connection (controller -> IngressClass -> Ingress resource). Although the `kubernetes.io/ingress.class` annotation (simple constant name) was never formally defined, it was widely supported by Ingress controllers to create a direct binding between Ingress controller and Ingress resources. Newly created Ingress resources should prefer using the field. However, even though the annotation is officially deprecated, for backwards compatibility reasons, ingress controllers should still honor that annotation if present.
# spec.default_backend { ... } â€” nested block (list; min=0; max=1)
# spec.default_backend.resource { ... } â€” nested block (list; min=0; max=1)
# spec.default_backend.resource.api_group: "string" â€” required. APIGroup is the group for the resource being referenced. If APIGroup is not specified, the specified Kind must be in the core API group. For any other third-party types, APIGroup is required.
# spec.default_backend.resource.kind: "string" â€” required. The kind of resource.
# spec.default_backend.resource.name: "string" â€” required. The name of the User to bind to.
# spec.default_backend.service { ... } â€” nested block (list; min=0; max=1)
# spec.default_backend.service.name: "string" â€” required. Specifies the name of the referenced service.
# spec.default_backend.service.port { ... } â€” nested block (list; min=1; max=1)
# spec.default_backend.service.port.name: "string" â€” optional. Specifies the name of the port of the referenced service.
# spec.default_backend.service.port.number: "number" â€” optional. Specifies the numerical port of the referenced service.
# spec.rule { ... } â€” nested block (list; min=0; max=unspecified)
# spec.rule.host: "string" â€” optional. host is the fully qualified domain name of a network host, as defined by RFC 3986. Note the following deviations from the "host" part of the URI as defined in RFC 3986: 1. IPs are not allowed. Currently an IngressRuleValue can only apply to the IP in the Spec of the parent Ingress. 2. The `:` delimiter is not respected because ports are not allowed. Currently the port of an Ingress is implicitly :80 for http and :443 for https. Both these may change in the future. Incoming requests are matched against the host before the IngressRuleValue. If the host is unspecified, the Ingress routes all traffic based on the specified IngressRuleValue. host can be "precise" which is a domain name without the terminating dot of a network host (e.g. "foo.bar.com") or "wildcard", which is a domain name prefixed with a single wildcard label (e.g. "*.foo.com"). The wildcard character '*' must appear by itself as the first DNS label and matches only a single label. You cannot have a wildcard label by itself (e.g. Host == "*"). Requests will be matched against the Host field in the following way: 1. If host is precise, the request matches this rule if the http host header is equal to Host. 2. If host is a wildcard, then the request matches this rule if the http host header is to equal to the suffix (removing the first label) of the wildcard rule.
# spec.rule.http { ... } â€” nested block (list; min=0; max=1)
# spec.rule.http.path { ... } â€” nested block (list; min=1; max=unspecified)
# spec.rule.http.path.path: "string" â€” optional. path is matched against the path of an incoming request. Currently it can contain characters disallowed from the conventional "path" part of a URL as defined by RFC 3986. Paths must begin with a '/' and must be present when using PathType with value "Exact" or "Prefix".
# spec.rule.http.path.path_type: "string" â€” optional. pathType determines the interpretation of the path matching. PathType can be one of the following values: * Exact: Matches the URL path exactly. * Prefix: Matches based on a URL path prefix split by '/'. Matching is done on a path element by element basis. A path element refers is the list of labels in the path split by the '/' separator. A request is a match for path p if every p is an element-wise prefix of p of the request path. Note that if the last element of the path is a substring of the last element in request path, it is not a match (e.g. /foo/bar matches /foo/bar/baz, but does not match /foo/barbaz). * ImplementationSpecific: Interpretation of the Path matching is up to the IngressClass. Implementations can treat this as a separate PathType or treat it identically to Prefix or Exact path types. Implementations are required to support all path types.
# spec.rule.http.path.backend { ... } â€” nested block (list; min=0; max=1)
# spec.rule.http.path.backend.resource { ... } â€” nested block (list; min=0; max=1)
# spec.rule.http.path.backend.resource.api_group: "string" â€” required. APIGroup is the group for the resource being referenced. If APIGroup is not specified, the specified Kind must be in the core API group. For any other third-party types, APIGroup is required.
# spec.rule.http.path.backend.resource.kind: "string" â€” required. The kind of resource.
# spec.rule.http.path.backend.resource.name: "string" â€” required. The name of the User to bind to.
# spec.rule.http.path.backend.service { ... } â€” nested block (list; min=0; max=1)
# spec.rule.http.path.backend.service.name: "string" â€” required. Specifies the name of the referenced service.
# spec.rule.http.path.backend.service.port { ... } â€” nested block (list; min=1; max=1)
# spec.rule.http.path.backend.service.port.name: "string" â€” optional. Specifies the name of the port of the referenced service.
# spec.rule.http.path.backend.service.port.number: "number" â€” optional. Specifies the numerical port of the referenced service.
# spec.tls { ... } â€” nested block (list; min=0; max=unspecified)
# spec.tls.hosts: ["list","string"] â€” optional. hosts is a list of hosts included in the TLS certificate. The values in this list must match the name/s used in the tlsSecret. Defaults to the wildcard host setting for the loadbalancer controller fulfilling this Ingress, if left unspecified.
# spec.tls.secret_name: "string" â€” optional. secretName is the name of the secret used to terminate TLS traffic on port 443. Field is left optional to allow TLS routing based on SNI hostname alone. If the SNI host in a listener conflicts with the "Host" header field used by an IngressRule, the SNI host is used for termination and value of the "Host" header is used for routing.
# timeouts { ... } â€” nested block (single; min=0; max=unspecified)
# timeouts.create: "string" â€” optional.
# timeouts.delete: "string" â€” optional.
