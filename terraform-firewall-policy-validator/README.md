# Terraform Firewall Policy Validator

A Python pre-change policy review tool for network engineers. It consumes Terraform JSON plans and checks supported firewall resources for potentially unsafe changes before deployment. It never runs Terraform itself, calls cloud APIs, alters state, or applies configuration.

## Why this project?

A successful Terraform plan or syntax check does not mean a network policy is safe. A deterministic policy gate can flag management access expansion, removed denies, unscoped distributed firewall policies and incomplete evidence before an engineer approves a change.

```text
Terraform plan JSON (before / after / unknown)
             |
      Provider adapters
   Azure NSG | GCP VPC | NSX DFW
             |
      Shared policy checks
             |
   JSON report + CI exit code
             |
       Human change review
```

## Quick start

Python 3.11+; standard library only. No Terraform installation, accounts, credentials or cloud infrastructure needed for the offline demo.

```shell
python validate.py --plan examples/clean-plan.json
python validate.py --demo
python validate.py --demo --format json --output report-demo.json
python -m unittest discover -s tests -v
```

The clean mock exits 0. The risky demo deliberately exits 2 because a planned rule contains an unresolved field. It also reports four high and two medium findings. These are synthetic review examples, not actual deployed configurations.

## Supported resources

| Provider | Terraform resource types |
|---|---|
| AzureRM | azurerm_network_security_rule, azurerm_network_security_group (inline rules) |
| Google | google_compute_firewall |
| VMware NSX | nsxt_policy_security_policy (inline rules), nsxt_policy_security_policy_rule |

Do not mix standalone and inline rule ownership for the same NSG or NSX policy. Provider schemas may differ by version; verify actual resource shapes. Other firewall-like types are reported UNKNOWN when identified by the type-name heuristic. Unrelated types are counted as ignored. No supported resources also yields UNKNOWN.

## Populated mock values

The fully populated example plan generator uses variables in examples/build_mock_plans.py.

- Azure approved admin subnet: 10.80.20.0/24; workload subnet: 10.80.10.0/24
- GCP mock VPC: atlas-demo-vpc; database subnet: 10.90.30.0/24
- NSX web/app segments: 10.70.10.0/24 and 10.70.20.0/24
- Exposure candidates: 0.0.0.0/0, ::/0, Azure wildcard *
- NSX scope: /infra/domains/default/groups/atlas-demo-workloads

All values are fictional. Regenerate both synthetic JSON fixtures with python examples/build_mock_plans.py.

## Review rules

| Code | Severity | Meaning |
|---|---|---|
| PUBLIC_SENSITIVE_PORTS | High | Any-source ingress ALLOW can match listed sensitive TCP ports |
| PUBLIC_ALL_PORTS | High | Any-source ingress ALLOW can match all ports/protocols |
| POLICY_REMOVAL | High | Supported firewall resource deleted/replaced; review availability/security |
| DENY_CHANGED | High | Before/after comparison finds prior deny removed or altered |
| RULE_DISABLED | High | A previously entirely enabled resource now includes a disabled rule |
| UNSCOPED_POLICY | High | NSX policy has rules but no explicit scope |
| LOGGING_OFF | Medium | GCP or NSX ALLOW does not indicate logging enabled |
| STATELESS_POLICY | Medium | NSX security policy explicitly stateless |
| PUBLIC_INGRESS | Medium | Any-source ingress not matching sensitive/all-port checks |
| SOURCE_REFERENCE / SERVICE_REFERENCE / NEGATED_SOURCE | Unknown | Additional policy context required |
| MASKED_POLICY / INCOMPLETE_PLAN / UNSUPPORTED_* / MALFORMED_POLICY | Unknown | Insufficient evidence or unsupported shape/action |

The sensitive TCP ports are SSH 22, Telnet 23, RDP 3389, VNC 5900, MySQL 3306, PostgreSQL 5432, WinRM 5985/5986. This list is an example baseline, not an exhaustive security standard.

The analyzer handles IPv4/IPv6 /0, explicit wildcard, Azure Internet tag, adjacent CIDRs covering the entire address family, numeric TCP protocol 6, port ranges, and omitted GCP/NSX Layer-4 port lists. It does not label all private source CIDRs as secure; it simply does not flag them as unrestricted. Disabled and deny-only rules are excluded from permissive ingress checks.

## Review an actual saved plan

Use a plan already generated through your approved Terraform review process. Creating a live plan may refresh state, contact providers and expose credentials or infrastructure metadata; this tool does not create a plan or authorize that action.

Export the saved plan to JSON (PowerShell):

```powershell
terraform show -json ./review.tfplan | Set-Content -Encoding utf8 ./plan.json
python validate.py --plan ./plan.json --format json --output ./report.json
```

On Linux/macOS, use terraform show -json review.tfplan > plan.json. Do not upload binary plan, state or actual plan JSON to public GitHub. See SECURITY.md.

## How the code works

1. validate() checks the plan format and resource_changes, including managed resources with no-op actions. Both replacement orders are detected.
2. relevant_mask() inspects Terraform after_unknown and sensitive masks to avoid treating unknown inputs as empty/any or displaying sensitive values.
3. policy_rules() extracts inline or standalone rules; rule_checks() adapts provider fields.
4. public_source() uses Python ipaddress to detect unrestricted CIDRs; port_flags() evaluates inclusive port ranges.
5. Comparisons mark new-resource, new-code, existing-code or not-compared for standalone resources. These labels compare finding codes, not a formal diff of effective packet permissions. Inline rules are not individually matched by position across plans.
6. Reports include severity, check code, sanitized resource address, nested rule index, evidence and recommendation. They deliberately omit raw plan fields.

Exit codes: 0 = no findings in covered checks; 1 = findings; 2 = unknown evidence or input/output error. Both nonzero statuses block a conservative CI gate. GitHub Actions runs offline tests and confirms the clean and risky demo exit behavior. It does not apply Terraform.

## Important limitations

This is a policy review heuristic, not a complete firewall simulator or compliance certification. It does not evaluate rule priority/shadowing, effective NSG attachment, GCP hierarchical policies, NSX category precedence, target and destination restrictions, routing/NAT, public reachability, application listeners or stateful session behavior. It does not inspect all possible sensitive services, partial public CIDRs, arbitrary address ranges, egress exposure, custom service references or unsupplied resources. It cannot prove a restrictive source is safe. NSX policy scope existence is checked, not group membership. Deny changes compare full rule objects, so even metadata changes can trigger a conservative review. Inline disabled-rule checks detect a transition from none disabled to some disabled, not individual rule identity. Unknown masks are conservative and may require manual review.

A clean report is a limited result, not a deployment approval. Use full (not targeted) plans with inventory and effective policy evidence. A missing resource in a plan cannot be discovered by this tool.

## Official references

- [Terraform JSON plan format](https://developer.hashicorp.com/terraform/internals/json-format)
- [Terraform show command](https://developer.hashicorp.com/terraform/cli/commands/show)
- [AzureRM NSG rule](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/network_security_rule)
- [AzureRM NSG inline rules](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/network_security_group)
- [Google Compute firewall](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/compute_firewall)
- [NSX policy resource](https://registry.terraform.io/providers/vmware/nsxt/latest/docs/resources/policy_security_policy)
- [NSX standalone rule](https://registry.terraform.io/providers/vmware/nsxt/latest/docs/resources/policy_security_policy_rule)

Validation: offline unit tests and synthetic JSON fixtures verified locally. No real provider plan or live infrastructure tested, applied or published.
