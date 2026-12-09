# VMware NSX Three-Tier Microsegmentation

Terraform infrastructure-as-code for a fictional VMware NSX Local Manager lab. It creates a Tier-1 logical gateway, three overlay segments, three segment-membership groups and an ordered stateful Distributed Firewall (DFW) policy.

## Architecture

```text
  Optional existing Tier-0 (north-south / hybrid edge)
            |   DISCONNECTED BY DEFAULT
    atlas-lab-t1 (distributed Tier-1)
       /           |           \
     web          app           db
 10.70.10.0/24 10.70.20.0/24 10.70.30.0/24
  VM .10         VM .10         VM .10
  GW .1          GW .1          GW .1
```

An existing Tier-0 and overlay transport zone are represented by fully populated fictional NSX Policy API paths. The project does not create or modify that existing Tier-0. Optional routed client/jump-host networks could reside on-premises or in another cloud behind an existing secured hybrid connection. This project does not build that connection, advertise into BGP itself, create VMs, DHCP, DNS, NTP or an edge cluster.

| Mock object | Value |
|---|---|
| Manager | nsx-manager.lab.example |
| Overlay TZ | atlas-overlay-tz |
| Existing T0 | atlas-lab-t0 |
| Client subnet | 10.80.10.0/24 |
| Jump host | 10.80.20.10/32 |
| Web | 10.70.10.10/24 |
| App | 10.70.20.10/24 |
| DB | 10.70.30.10/24 |

## Traffic policy

| Source | Destination | Service | Action |
|---|---|---|---|
| Approved client subnet | Web | TCP/443 | Allow, log |
| Web | App | TCP/8443 | Allow, log |
| App | DB | TCP/5432 | Allow, log |
| Approved jump host | All three lab tiers | TCP/22 | Allow, log |
| Any | Any within lab policy scope | All remaining IP traffic | Drop, log |

The policy is stateful: permitted connection replies do not require broad reverse allows. TCP strict enforces the handshake. Scope is limited to the new segment-member groups, not the entire data center. All other flows, including DNS/NTP/updates and same-tier traffic, are intentionally not permitted by this lab policy. Before real workload use, document necessary dependencies and add precise approved rules. No uncontrolled public ingress or internet egress.

## Safe offline demonstration

Terraform 1.12.2+; provider vmware/nsxt 3.12.1. An internet connection is needed to download the provider, not to connect to an NSX manager.

```shell
terraform fmt -check -recursive
terraform init -backend=false -input=false
terraform validate
terraform test
```

The test file declares mock_provider and plan-only runs. It exercises actual Terraform expressions and provider schema, without NSX credentials or a real NSX connection. Do not use ordinary terraform plan as an offline substitute; planning can contact the real provider. The acknowledgement defaults false; it is an extra precondition, not an authorization boundary. A deliberately failing mock case verifies it.

## File guide

- providers.tf: pinned provider, TLS verification enabled, environment-based authentication
- variables.tf: populated mock values, CIDR validation and opt-in settings
- main.tf: derived gateway IPs, Tier-1, overlay segments and group membership
- firewall.tf: explicit ordered DFW rules, inline service entries, logged default deny scoped to lab
- outputs.tf: static VM IP plan and policy paths
- terraform.tfvars.example: non-secret example values, not auto-loaded
- tests/: mock-provider Terraform plan tests
- .github/workflows/: offline formatting, validation and mock test pipeline

## Lab prerequisites and change controls

This repository is for demonstration, not direct production deployment. No apply/destroy command is included. An authorized administrator would need to confirm NSX release/provider compatibility, licensing for DFW, Local Manager scope, prepared transport nodes, existing overlay transport zone, guest IP discovery, existing policy precedence/exclusions, unused CIDRs and unique resource names. For optional Tier-0 attachment, also validate route redistribution/filtering, upstream return routing, gateway/firewall policy, NAT design, capacity and failure domains. Peer cloud traffic requires separately approved private encrypted transport; this project contains no VPN configuration.

For an approved disposable lab, replace the fictional manager/TZ/T0 paths with verified lab values and use the minimum supported scoped identity. Use a trusted CA and approved credential injection. Confirm the semantic behavior of the provider defaults on the target version. Review actual plan, backup/export relevant policy, validate out-of-band access, and obtain change approval before any apply. Stage new isolated segments first (without workloads), verify groups and DFW realization before attaching sample VMs or enabling upstream routing.

Validate allowed flows and negative tests from representative VMs, check group membership and DFW hits, confirm return traffic, verify unrelated workloads are unaffected and inspect upstream routes if connectivity is enabled. Roll back if unintended enforcement, route propagation or availability changes occur; isolate new workloads and revert only approved lab-owned changes using reviewed prior configuration/state. Do not blindly destroy shared resources or disable DFW globally.

## References (pinned provider)

- [Provider authentication](https://github.com/vmware/terraform-provider-nsxt/blob/v3.12.1/docs/index.md)
- [Tier-1 gateway](https://github.com/vmware/terraform-provider-nsxt/blob/v3.12.1/docs/resources/policy_tier1_gateway.md)
- [Segment](https://github.com/vmware/terraform-provider-nsxt/blob/v3.12.1/docs/resources/policy_segment.md)
- [Group](https://github.com/vmware/terraform-provider-nsxt/blob/v3.12.1/docs/resources/policy_group.md)
- [Security policy](https://github.com/vmware/terraform-provider-nsxt/blob/v3.12.1/docs/resources/policy_security_policy.md)

Local validation: Terraform formatting passed and signed provider installation succeeded. Schema validation and mock tests were attempted on Windows, but the local Terraform/provider RPC mutual-TLS handshake failed (certificate signed by unknown authority); test assertions could not execute. The included Linux GitHub Actions workflow provides a separate validation path, not yet run. No real NSX deployment was attempted.

