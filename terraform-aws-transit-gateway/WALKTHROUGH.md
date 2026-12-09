# Design walkthrough

1. modules/address-plan validates three distinct canonical /16 prefixes and uses cidrsubnet to derive twelve /24 subnets across two AZs.
2. Its route matrix permits prod->shared, dev->shared and their return paths, not direct prod/dev connectivity.
3. The provider-free root exposes that plan. Terraform tests inspect the exact route set and distinct subnets without credentials.
4. native/main.tf consumes the same module, creates VPCs/private subnets, TGW attachment and a route table per domain, explicitly disables default propagation and association.
5. Each source attachment associates with its own table; static TGW routes point to the destination attachment. Workload routes then point to the TGW.
6. An illustrative HTTPS security group restricts shared workload ingress to the two spokes. No workload is created or attached.

## Change review
Before an approved lab deployment, validate account/region, non-overlap, costs, association behavior, return routes and SG/NACL policy. Check that Prod->Shared and Dev->Shared work, and Prod->Dev fails. Confirm no shared appliance forwards between isolated domains. No live provider or packet forwarding validated.
