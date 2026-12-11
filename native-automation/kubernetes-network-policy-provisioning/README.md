# Kubernetes Network Policy Provisioning

Creates ingress-only NetworkPolicy for app=web and managed-by=atlas-lab; permits same-namespace app=client on TCP 8080. Existing namespace and enforcing CNI required. Other policies are additive, not overridden. No egress changes. Explicit acknowledgement required. A real apply can isolate workloads: verify expected and denied sources, review prior policy and restore approved manifest if necessary.

From this directory: `terraform init -backend=false`, `terraform validate`, `terraform test`. For real deployment prepare private variables and review plan; fictional example must not be deployed.
