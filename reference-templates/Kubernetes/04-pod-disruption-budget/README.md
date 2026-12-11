# Kubernetes — Pod Disruption Budget

Targets only labelled service workload, assumes >=2 healthy replicas for maintenance. PDB protects supported voluntary evictions, not every outage or deployment rollout. Review selector, HPA bounds and drain behavior before use.

**Files:** `versions.tf` pins Terraform/provider; `variables.tf` documents inputs; `main.tf` defines the resource; `example.tfvars.example` holds synthetic values; `tests/mock.tftest.hcl` validates plan behavior without cloud credentials.

## Offline checks
Run `terraform fmt -check -recursive`, `terraform init -backend=false`, `terraform validate`, `terraform test`. Initialization downloads the pinned provider; tests use mock providers. Never run `apply` for this reference.

## Parameters
The example covers common operational inputs. See `RESOURCE-SCHEMA.md` for the complete pinned-provider attribute/nested-block inventory and [official resource documentation](https://registry.terraform.io/providers/hashicorp/kubernetes/2.38.0/docs/resources/pod_disruption_budget_v1) for conflicts, legal values and conditional requirements. Computed-only attributes cannot be entered.

## Security
Authenticate using your organization's approved short-lived identity and least privilege. Do not hardcode keys, credentials, real IDs, or customer networks. Keep Terraform state and plans protected. Use plan review, change control and rollback sequencing before any authorized deployment.
