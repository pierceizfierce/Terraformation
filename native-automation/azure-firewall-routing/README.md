# Azure Firewall and User-Defined Routing


   Provisions a dedicated VNet, AzureFirewallSubnet (/26), workload subnet,
Standard Azure Firewall with a static Standard public IP, firewall policy,
exact FQDN HTTPS allow rules and a workload-only default route targeting the
firewall private IP. Mock addresses: 10.70.0.0/16, 10.70.0.0/26,
10.70.10.0/24. No workloads are deployed and no pre-existing route tables
are changed. Unmatched traffic is denied. This is a simple Internet egress
design, not forced tunneling or full east-west inspection; more-specific
VNet or peering routes may bypass the default route. DNS must be resolvable,
and required cloud platform/service endpoints need separate review.
Azure Firewall is billable and may have substantial cost even without traffic.
Validate effective routes, allowed and denied probes, firewall logs, and return
traffic before onboarding workloads. Diagnostic settings can be added once
an approved logging destination exists.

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
