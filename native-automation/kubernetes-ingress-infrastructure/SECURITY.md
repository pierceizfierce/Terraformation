# Security — Kubernetes TLS Ingress Infrastructure

Use authorized identities, scoped permissions, and an approved encrypted,
access-controlled remote backend for shared Terraform state. Do not commit
kubeconfig, certificate material, state, saved plans, authentication tokens
or private variables. Review every live plan, cost, dependencies and rollback.
Provider versions and checksums are pinned. Tests replace real providers with
mocked plans; no live cluster or cloud resources are touched.

Use only an existing, trusted kubeconfig with the explicitly requested context.
The configuration validates the file's context and HTTPS/TLS setting; kubeconfig
auth plugins can execute local code, so inspect and trust the file before Terraform
loads it. Namespaces are restricted to non-system lab scope. RBAC examples are
not bound or applied by this project. For Azure RBAC-enabled AKS use the approved
Azure authorization model. Do not run against a cluster that is not the intended one.
