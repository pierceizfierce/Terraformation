# Azure AKS Cluster Provisioning


   Creates a resource group, VNet, node subnet, user-assigned control plane identity
and scoped Network Contributor assignment, and a private AKS cluster using Azure CNI
Overlay+Cilium, Entra Azure RBAC, OIDC and workload identity. The system node pool
is reserved for system workloads. Add a user pool via the separate node-pool project
before deploying apps.
Mock addressing: VNet 10.40.0.0/16, nodes 10.40.10.0/24, Pods 10.244.0.0/16,
Services 10.96.0.0/16. Check all ranges against your enterprise IPAM, peering,
on-prem routes and AKS regional constraints. Outbound is managed standard LB;
private nodes/API do not mean private-only egress.
Prerequisites: approved subscription, pre-registered Microsoft.ContainerService,
Network, ManagedIdentity and other required providers, existing Entra group,
authorized role assignment rights, private network/DNS access to API. No cloud
credentials or kubeconfig are output. The Standard tier and nodes are billable.
Verify requested VM SKU and Kubernetes version availability in your region.

   ## Offline validation (no cloud authentication or infrastructure)

   From this project directory:
   ```bash
   terraform init -backend=false
   terraform fmt -check -recursive
   terraform validate
   terraform test
   ```
   Tests use mocked provider plans and intentional bad-input rejection. Native provider
   packages are downloaded during initialization. Linux Terraform 1.14.3 validation
   passed with the pinned signed providers. No live provider plan or apply has run.

   ## Real infrastructure (separate approved change)

   Copy lab.example.tfvars to a private variable file outside the repository, set
   actual authorized values, configure authenticated CLI and appropriate secure state backend.
   Run terraform init, then terraform plan -var-file=/private/lab.tfvars.
   Review resource changes, quota, cost, RBAC, IPAM and private API reachability.
   Use an explicit apply only after approval. Do not use the fictional example IDs.
   Refer to SECURITY.md for additional guidance.
