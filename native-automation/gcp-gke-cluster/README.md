# GCP GKE Cluster Provisioning


   A simple private zonal Standard GKE cluster on a pre-existing VPC and subnet
with two workers, Dataplane V2, Workload Identity Federation, Shielded Nodes
and a dedicated node service account. Uses an existing VPC rather than duplicating
the older full VPC/GKE project.
Prerequisites: enabled Compute, GKE, IAM APIs; existing subnet with pod and service
secondary ranges, Private Google Access and approved NAT/egress as needed;
existing dedicated node service account with minimal required roles (including
roles/container.defaultNodeServiceAccount where applicable), and a reachable
private API path. Mock control-plane range: 172.16.100.0/28. Validate it against
the VPC and hybrid networks. Example IDs are fictional and must be replaced.
Deletion protection is enabled; any removal requires explicit reviewed config
change. Zonal single-region lab is not a highly available regional design.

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
