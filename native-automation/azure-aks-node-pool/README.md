# AKS Node Pool Management


   Creates a separately managed Linux application pool on an existing VMSS-backed
AKS cluster. Inputs are full cluster/subnet ARM IDs (exported by the AKS root).
One to four nodes by default, with autoscaler managing actual node count;
Terraform validates min/initial/max order and avoids fighting autoscaler drift.
Node labels identify application workloads; the system pool remains separate.
Prerequisites: compatible cluster version/VM SKU, subnet headroom for surge,
cluster identity network permissions and approved maintenance plan.
Changing VM size or subnet can require rotation/replacement; review plan and drain/
disruption strategy before authorizing. Never destroy a pool with unreviewed workloads.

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
