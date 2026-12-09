# Interview guide

## Pitch

I built a Python firewall policy validator that evaluates Terraform JSON plans before deployment. It supports Azure NSGs, Google Cloud classic VPC firewall rules and VMware NSX distributed firewall policies. The tool parses before/after values, recognizes unknown or sensitive fields, classifies potentially risky ingress, missing logging and policy removals, and returns machine-readable findings with a CI exit code. It never applies changes.

## Demo

Run python validate.py --plan examples/clean-plan.json, then python validate.py --demo. The unsafe fixture expands Azure SSH/RDP to all sources, expands GCP PostgreSQL to all IPv6 sources, removes an NSX deny, contains an unknown NSX service and deletes a legacy Azure rule. Explain why both findings and unknown evidence block automatic approval.

## Explain the code

- Terraform plan JSON provides resource_changes, actions, before, after and masks.
- Provider adapters normalize different representations: Azure access/direction, GCP allow blocks, NSX action and service entries.
- ipaddress collapses adjacent networks and checks /0 without string-only matching.
- Port matching uses numeric inclusive bounds rather than expanding every port.
- Unknown values must not be interpreted as empty (which can mean ANY).
- Deletion and replacement can affect both security and availability.
- JSON reports use fixed evidence text and redacted instance indices.
- Tests exercise clean/risky fixtures, IPv6, ranges, references, masks, removals, no-op and CLI behavior.

## Common interview questions

**Why isn't terraform validate sufficient?** It verifies configuration syntax and provider schema, not whether a firewall allows the wrong traffic.

**How does this differ from the GCP network auditor?** The auditor examines existing configuration. This tool examines proposed infrastructure changes before deployment and detects possible regressions.

**Why check before and after?** To identify newly introduced finding codes and removed/altered deny rules, rather than only evaluating the final planned shape.

**Why not call any-source rule a confirmed vulnerability?** Firewall priority, associations, target scope, routing, higher-level controls and workload listeners affect reachability. A candidate allow is evidence for review, not proof.

**What does after_unknown mean?** Terraform cannot determine some values until apply. The validator fails closed on policy-relevant unknowns rather than treating the result as safe.

**What if an NSX rule uses named groups and services?** Resolve those definitions using approved inventory and evaluate effective membership. This version returns UNKNOWN for unresolved sources or service references.

**What does CI do?** It runs unit tests and verifies that clean sample passes while risky sample fails closed. A real reviewed plan can be supplied in a protected pipeline before manual approval.

**What would you improve?** Versioned provider schema fixtures from disposable labs, exact source/destination set comparisons, priority/overlap checks, effective policy resolution, exception approval with expiry, signed plan provenance and integration tests. These are future work, not implemented features.

## Be honest about validation

The tests use synthetic Terraform-shaped plan data. No live Terraform provider, actual firewall, cloud deployment or production change was tested.
