# VMware — Distributed Port Group

Creates new isolated distributed port group only; no NIC or host migration. Existing vDS, approved VLAN allowed on upstream trunks, policy and capacity required. Verify actual vCenter security and teaming policy; do not modify management VLAN.

**Files:** `versions.tf` pins Terraform/provider; `variables.tf` documents inputs; `main.tf` defines the resource; `example.tfvars.example` holds synthetic values; `tests/mock.tftest.hcl` validates plan behavior without cloud credentials.

## Offline checks
Run `terraform fmt -check -recursive`, `terraform init -backend=false`, `terraform validate`, `terraform test`. Initialization downloads the pinned provider; tests use mock providers. Never run `apply` for this reference.

## Parameters
The example covers common operational inputs. See `RESOURCE-SCHEMA.md` for the complete pinned-provider attribute/nested-block inventory and [official resource documentation](https://registry.terraform.io/providers/vmware/vsphere/2.14.2/docs/resources/distributed_port_group) for conflicts, legal values and conditional requirements. Computed-only attributes cannot be entered.

## Security
Authenticate using your organization's approved short-lived identity and least privilege. Do not hardcode keys, credentials, real IDs, or customer networks. Keep Terraform state and plans protected. Use plan review, change control and rollback sequencing before any authorized deployment.

Inject `TF_VAR_vsphere_user` and `TF_VAR_vsphere_password` through approved secret integration; never tfvars or command history. Tests use synthetic values only.
