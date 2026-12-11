# AWS — S3 Bucket

Globally unique synthetic bucket name. Companion guardrails explicitly block public access, enforce bucket-owner ownership, enable versioning and encryption. Grant scoped IAM; review retention, cost and lifecycle.

**Files:** `versions.tf` pins Terraform/provider; `variables.tf` documents inputs; `main.tf` defines the resource; `example.tfvars.example` holds synthetic values; `tests/mock.tftest.hcl` validates plan behavior without cloud credentials.

## Offline checks
Run `terraform fmt -check -recursive`, `terraform init -backend=false`, `terraform validate`, `terraform test`. Initialization downloads the pinned provider; tests use mock providers. Never run `apply` for this reference.

## Parameters
The example covers common operational inputs. See `RESOURCE-SCHEMA.md` for the complete pinned-provider attribute/nested-block inventory and [official resource documentation](https://registry.terraform.io/providers/hashicorp/aws/5.100.0/docs/resources/s3_bucket) for conflicts, legal values and conditional requirements. Computed-only attributes cannot be entered.

## Security
Authenticate using your organization's approved short-lived identity and least privilege. Do not hardcode keys, credentials, real IDs, or customer networks. Keep Terraform state and plans protected. Use plan review, change control and rollback sequencing before any authorized deployment.

Additional `guardrails.tf` explicitly configures public access blocks, ownership, versioning and SSE-S3 encryption. See `GUARDRAIL-SCHEMA.md` and `guardrail-options.tf` for full companion resource options.
