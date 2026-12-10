# Kubernetes TLS Ingress Infrastructure


   Provisions one networking.k8s.io/v1 Ingress using an explicit existing
IngressClass, exact hostname, namespace-local existing TLS Secret reference,
and backend Service/port. No certificate contents are read and no controller,
DNS record or TLS Secret is installed. Controller-specific settings determine
public/private exposure, HTTP redirect behavior, certificate management and
backend encryption; TLS on the Ingress alone does not guarantee those controls.
Review the selected controller and its traffic path before setting the exposure
acknowledgement. Verify host routing, SNI, DNS, certificate and backend
EndpointSlice readiness. Use a dedicated lab namespace; do not overwrite an
existing unrelated Ingress or re-use its state.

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
