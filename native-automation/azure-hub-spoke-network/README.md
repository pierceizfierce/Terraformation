# Azure Hub-and-Spoke Networking


   Builds one hub and two spokes by default, with bidirectional VNet peering,
separate /24 work subnets, and deny-unapproved-inbound spoke NSGs.
The map of unique canonical /16 networks is the source of truth.
Mock VNet ranges: hub 10.60.0.0/16, app 10.61.0.0/16, data 10.62.0.0/16;
each subnet is the tenth /24. Peering is non-transitive; gateway transit,
use-remote-gateways and forwarded traffic are disabled. No firewall or VPN
gateway is created in this root. The spoke NSGs intentionally block ingress
until service-owner-approved allow rules are added at higher priority.
Egress is not restricted by this root. Validate effective routes, NSGs and
peering state before introducing workloads.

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
