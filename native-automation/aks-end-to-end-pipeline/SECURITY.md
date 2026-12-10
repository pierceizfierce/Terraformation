# Security — End-to-End AKS Automation Pipeline

Authenticate using approved cloud CLI/federation/managed workload identity.
Never place tokens, client secrets or kubeconfigs in Terraform variables or outputs.
Terraform state can contain sensitive material even when outputs are safe. Use an
approved encrypted remote backend with locking and scoped RBAC for shared use;
the lab does not configure one automatically. Keep local state and plans outside Git.
Run mock tests without credentials. Read a real plan carefully; provision only after
approval, IPAM review, quota and cost review. Protect state and work with one writer.
Destroy is a separate change with outage/data-loss implications; review its plan.

The application stage requires explicit context confirmation. Keep the private kubeconfig outside Git; staging errors stop later steps, but existing resources are not rolled back automatically. Review and remediate partial changes under change control.
