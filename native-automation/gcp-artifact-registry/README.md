# GCP Artifact Registry


   Creates a regional Docker Artifact Registry repository with immutable tags,
default Google-managed encryption, and a repository-scoped reader IAM binding
for an existing dedicated service account. Does not create credentials,
public IAM grants, push permissions or service-account keys.
Ensure Artifact Registry API is enabled, the service account exists, and
clients have approved egress/Private Google Access as appropriate. Immutable
tags complement, but do not replace, image digest pinning and vulnerability
review. Use separate authorized writer identity and consider CMEK, cleanup
retention, audit logs and VPC Service Controls for production. Billing applies.

   ## Offline validation

   ```bash
   terraform init -backend=false
   terraform fmt -check -recursive
   terraform validate
   terraform test
   ```

   Tests use pinned signed providers in mocked plan mode. No real cloud resources
   or credentials were used. Create a separate private variable file from
   lab.example.tfvars only after replacing fictional values and reviewing
   address plan, quota, cost, authentication, and rollback. Review terraform plan
   before any explicitly approved apply. Never share state or saved plans.
