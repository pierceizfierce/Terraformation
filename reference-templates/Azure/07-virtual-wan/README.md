# Azure â€” Virtual Wan

WAN only; hubs, gateway, connections and route propagation are separate. Branch-to-branch traffic disabled by default.

**Files:** `versions.tf` pins Terraform/provider; `variables.tf` documents inputs; `main.tf` defines the resource; `example.tfvars.example` holds synthetic values; `tests/mock.tftest.hcl` validates plan behavior without cloud credentials.

## Offline checks
Run `terraform fmt -check -recursive`, `terraform init -backend=false`, `terraform validate`, `terraform test`. Initialization downloads the pinned provider; tests use mock providers. Never run `apply` for this reference.

## Parameters
The example covers common operational inputs. See `RESOURCE-SCHEMA.md` for the complete pinned-provider attribute/nested-block inventory and [official resource documentation](https://registry.terraform.io/providers/hashicorp/azurerm/4.67.0/docs/resources/virtual_wan) for conflicts, legal values and conditional requirements. Computed-only attributes cannot be entered.

## Security
Authenticate using your organization's approved short-lived identity and least privilege. Do not hardcode keys, credentials, real IDs, or customer networks. Keep Terraform state and plans protected. Use plan review, change control and rollback sequencing before any authorized deployment.
