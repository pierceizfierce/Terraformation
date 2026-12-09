# Interview guide

## 60-second summary

I built a VMware NSX microsegmentation design using Terraform and the NSX Policy API provider. Three overlay segments connect to an isolated Tier-1 logical gateway. Segment membership groups define the distributed firewall scope. Stateful rules permit only approved web ingress, web-to-app API traffic, app-to-database sessions and a restricted management jump host. A logged default drop denies unapproved workload connections. The mock test suite validates resource relationships and security configuration without cloud or NSX credentials.

## Explain the code

- providers.tf pins the version and enables certificate verification. The provider translates Terraform resource operations into NSX REST API requests.
- variables.tf separates environment values from logic and rejects duplicate mock networks.
- main.tf derives gateways with cidrhost, uses for_each to create three segments and groups, and references paths so Terraform builds its dependency graph.
- firewall.tf defines ordering, scope, stateful inspection, inline TCP service definitions and the last catch-all DROP.
- outputs.tf exposes non-secret resource paths and the sample guest IP plan.
- tests run plans against a mock provider; no real resources are provisioned.

## Questions you should be able to answer

**Tier-0 versus Tier-1?** Tier-0 provides external connectivity when appropriately configured; Tier-1 routes application segments. This project creates only Tier-1 and optionally attaches a verified existing Tier-0.

**Why use DFW instead of only an edge firewall?** East-west traffic between VMs may not traverse an upstream appliance. Distributed enforcement on prepared workloads can restrict lateral movement even inside a virtual data center.

**Why group segments instead of a global any/any rule?** Group scope limits the intended enforcement boundary. Segment membership follows the workload network; IP-based external sources further restrict ingress. A group containing only IP expressions is not used as an Applied To workload scope here.

**How do Terraform references affect deployment order?** Segment references Tier-1 path, group references segment path, and policy references group paths. Terraform derives dependencies from references.

**Why does the return path not need an allow rule?** Stateful inspection tracks permitted connections. The policy does not allow new reverse-direction connections by default.

**What about hybrid connectivity?** The optional Tier-0 attachment and connected route advertisement permit an approved upstream hybrid routing design. Actual physical uplinks, BGP, VPN and firewall configuration are separate prerequisites and are not provisioned.

**What do the tests prove?** Syntax/schema and plan-level assertions under mock data, not live API behavior or packet forwarding. I would validate in a disposable NSX lab before deploying real workloads.

**What could cause an outage?** A wrongly scoped drop, existing policy ordering, missing DNS/NTP/identity dependencies, overlapping prefixes or premature Tier-0 route advertisements. Review scope and routing, stage new empty networks, validate negative and positive test cases, and keep a reviewed rollback.

## Study order

Read variables.tf, main.tf, firewall.tf, then tests/microsegmentation.tftest.hcl. Explain one flow (web to database should fail; web to app should pass if the listener and path exist). Be honest that this is a design and mock-validated Terraform project, not production deployment experience.
