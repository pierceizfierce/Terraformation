# Azure Application Gateway with WAF


   An HTTPS-only WAF_v2 Application Gateway, using an existing dedicated subnet,
approved Standard static public IP, user-assigned identity and versionless Key Vault
certificate reference; no PFX or certificate password is ingested. A WAF policy
enables OWASP managed rules in Prevention mode. Bounded autoscale 1–3; SNI frontend;
HTTPS backend and health probe at /healthz. Targets exact private origin FQDNs.
This intentionally proposes a public HTTPS frontend, requiring explicit
acknowledgement; WAF is not authentication or an IP allowlist. Restrict actual
management/application access per approved policy and verify subnet NSGs/UDRs,
gateway control-plane requirements, DNS resolution and backend certificates.
The backend must present a trusted certificate matching the configured FQDN.
Key Vault must have soft-delete, network access and appropriate secret permissions
for the gateway identity. Existing gateway subnet, public IP, identity and resource
group are prerequisites. Billable WAF_v2 and public IP; no workload deployment.
Validate listener/SNI, WAF health/logging, backend health, certificate rotation
and expected allow/deny behavior before accepting service.

   ## Validate offline
   ```bash
   terraform init -backend=false
   terraform fmt -check -recursive
   terraform validate
   terraform test
   ```
   Provider-backed schema validation and mocked plan tests use no cloud credentials.
   The sample variable file contains fictional targets, and Kubernetes mock context
   points to an unreachable documentation address without credentials. Do not
   use it for a live plan. Prepare a private variable file with real authorized
   targets, review Terraform plan, state configuration and change control.
   A real plan can access remote APIs; only explicit operator-approved apply may
   change infrastructure. No live deployment was tested.
