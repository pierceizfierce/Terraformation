# Azure Private DNS Resolver

Creates a resolver on an existing approved hub VNet with dedicated inbound/outbound subnets delegated to Microsoft.Network/dnsResolvers. Links a single approved spoke and forwards only corp.example.com. to redundant on-premises DNS servers 10.90.10.53/54 (mock). Requires reachable UDP/TCP 53, compatible regions, nonoverlapping delegated subnets, existing private zones linked to the resolver VNet as appropriate, and review of conditional forwarding in both directions. Avoid loops. Verify from spoke and hybrid client using both UDP and TCP; inspect assigned inbound address then configure on-prem forwarding separately. Billable.

From this directory: `terraform init -backend=false`, `terraform validate`, `terraform test`. For real deployment prepare private variables and review plan; fictional example must not be deployed.
