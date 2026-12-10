# Azure Private Container Registry


   Creates a Premium ACR registry with admin account, anonymous pull, public
network and network bypass disabled, plus a private endpoint in an existing
approved subnet and integration with the existing privatelink.azurecr.io
DNS zone. Requires an available unique registry name, private endpoint subnet,
properly linked private DNS zone, and clients routed to the endpoint.
Registry access and data-endpoint resolution must be verified from AKS
nodes/build runners. Use scoped Entra authentication, grant pull and push
roles separately as dictated by the registry authorization mode, and use
workload identity for CI where supported. The registry is billable.
Private endpoint deployment does not automatically create a VNet link.
Confirm Azure private DNS records and image pull tests before deployment.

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
