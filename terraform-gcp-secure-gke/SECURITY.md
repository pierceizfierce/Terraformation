# Security design and limitations

## Configured controls

- Private worker nodes without external IPv4 addresses.
- Public Kubernetes API endpoint restricted to an administrator IPv4 /32; this is not a private-only control plane. IAM and RBAC remain necessary.
- Dedicated node service account with the documented GKE baseline node role, rather than broad Editor privileges. OAuth scope is cloud-platform; IAM limits effective Google API permissions.
- Workload Identity Federation enabled; workload-specific IAM grants are not created.
- Shielded nodes, worker Secure Boot and integrity monitoring.
- Regular release channel, automatic node repair and upgrades.
- Dataplane V2; optional demo namespace default-deny policy is not applied by Terraform.
- Cloud NAT error logging; NAT does not provide destination-based egress security.
- ADC authentication without embedded credentials or downloaded service account keys.

## Lab tradeoffs

One zonal worker by default, local Terraform state, deletion protection disabled, restricted public API endpoint, no explicit egress destination filtering, no workload-specific IAM or allow policies, no custom application deployment or centralized security monitoring. CIDRs are illustrative; separate IP ranges alone are not security boundaries.

For production, evaluate regional HA, autoscaling, private administration, remote state with restricted IAM and versioning, deletion protection, organization policies, logging/alerting, scoped workload identity, explicit network policies, egress control, image supply-chain controls and CI/CD with federated authentication.

## Sensitive files

Never publish actual tfvars, state, plan files, ADC credentials, service account keys or kubeconfig. The ignore file is a safeguard, not a secret scanner. Review staged files and use secret scanning. If a credential is exposed, revoke/rotate it promptly and assess access logs; deleting a Git commit alone is not sufficient.

## Status

Design controls are declared, not proven operational. No live deployment or security test has been performed. See README for validation and cleanup.
