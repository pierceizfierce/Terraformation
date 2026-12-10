# Kubernetes Service Provisioning


   Create ClusterIP by default with explicit port mapping and app/managed-by selector.
NodePort requires acknowledgement and exposes a port on nodes according to
cluster/network behavior. LoadBalancer requires acknowledgement, the correct
AKS/GKE platform and explicit canonical non-default IPv4 source CIDRs. Uses
official internal LB annotations for AKS or GKE, never a generic public LB
option. Example approved source: 10.60.0.0/24. These annotations request
private behavior; they are not an enforcement boundary on an incompatible
cluster. Verify the actual selected platform, controller, allocated frontend
IP and firewall/NSG rules before accepting service. Source ranges depend on
cloud-controller support; validate from allowed and denied sources.
No workloads, public DNS or external probes are created. Changing a service
type can change client reachability and cost. Review before modifying existing
objects. No wait for LB provisioning is performed; validate asynchronously.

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
