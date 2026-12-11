"""Offline firewall review of Terraform show -json plans. Never applies changes."""

import argparse
import ipaddress
import json
import re
import sys
from datetime import datetime, timezone
from pathlib import Path

# Port numbers represent commonly sensitive management/data services.
# They are an opinionated review baseline, not an organizational compliance standard.
SENSITIVE_PORTS = (22, 23, 3389, 5900, 3306, 5432, 5985, 5986)
SUPPORTED = {
    "azurerm_network_security_rule": "azure",
    "azurerm_network_security_group": "azure",
    "google_compute_firewall": "gcp",
    "nsxt_policy_security_policy": "nsx",
    "nsxt_policy_security_policy_rule": "nsx",
}
AZURE_FIELDS = {
    "access",
    "direction",
    "protocol",
    "source_address_prefix",
    "source_address_prefixes",
    "source_application_security_group_ids",
    "destination_port_range",
    "destination_port_ranges",
}
GCP_FIELDS = {
    "direction",
    "disabled",
    "source_ranges",
    "source_tags",
    "source_service_accounts",
    "allow",
    "deny",
    "log_config",
    "enable_logging",
    "deletion_policy",
}
NSX_FIELDS = {
    "action",
    "direction",
    "disabled",
    "source_groups",
    "sources_excluded",
    "services",
    "service_entries",
    "logged",
}


def has_true(tree):
    # Terraform masks may contain nested objects/lists; only literal true is unknown/sensitive.
    if isinstance(tree, dict):
        return any(has_true(v) for v in tree.values())
    if isinstance(tree, list):
        return any(has_true(v) for v in tree)
    return tree is True


def relevant_mask(mask, kind):
    # Ignore computed IDs, revisions and paths unrelated to rule matching.
    # Never read a masked policy field as if it were a known empty list.
    if mask is True:
        return True
    if not isinstance(mask, dict):
        return False
    if kind in ("azurerm_network_security_group", "nsxt_policy_security_policy"):
        key, fields = (
            ("security_rule", AZURE_FIELDS | {"name"})
            if kind.startswith("azure")
            else ("rule", NSX_FIELDS | {"display_name"})
        )
        if kind == "nsxt_policy_security_policy" and any(
            has_true(mask.get(f)) for f in ("scope", "stateful")
        ):
            return True
        nested = mask.get(key)
        if nested is True:
            return True
        if isinstance(nested, list):
            return any(
                item is True
                or (
                    isinstance(item, dict)
                    and any(has_true(item.get(f)) for f in fields)
                )
                for item in nested
            )
        return has_true(nested)
    fields = (
        AZURE_FIELDS
        if kind.startswith("azure")
        else GCP_FIELDS
        if kind.startswith("google")
        else NSX_FIELDS
    )
    return any(has_true(mask.get(f)) for f in fields)


def blocks(value):
    # Terraform providers represent nested repeatable HCL blocks as JSON arrays.
    if value is None:
        return []
    if not isinstance(value, list) or not all(isinstance(v, dict) for v in value):
        raise ValueError("Expected list of rule blocks")
    return value


def strings(value):
    if value is None or value == "":
        return []
    if isinstance(value, (str, int)) and not isinstance(value, bool):
        return [str(value)]
    if isinstance(value, list) and all(
        isinstance(v, (str, int)) and not isinstance(v, bool) for v in value
    ):
        return [str(v) for v in value if v != ""]
    raise ValueError("Expected string or list")


def public_source(values):
    # Any, Azure Internet tag, or an explicit /0 qualifies. Collapse adjacent
    # CIDRs so 0.0.0.0/1 plus 128.0.0.0/1 also counts as unrestricted.
    # Other tags, ASGs and NSX group paths require additional context.
    networks, unresolved = [], False
    for value in values:
        if value.lower() in ("*", "any", "internet"):
            return True, False
        try:
            networks.append(ipaddress.ip_network(value, strict=False))
        except ValueError:
            unresolved = True
    for version in (4, 6):
        merged = ipaddress.collapse_addresses(
            n for n in networks if n.version == version
        )
        if any(n.prefixlen == 0 for n in merged):
            return True, unresolved
    return False, unresolved


def port_flags(protocol, ports, empty_means_any=False):
    # Parse exact ports and inclusive ranges without expanding 65,536 integers.
    # Protocol numbers 6/17 represent TCP/UDP. Non-TCP protocols do not match
    # this project's TCP management-service list.
    protocol = protocol.lower()
    if protocol in ("*", "any", "all", "-1"):
        return True, set(SENSITIVE_PORTS)
    if protocol not in ("tcp", "6", "udp", "17"):
        return False, set()
    if not ports and empty_means_any:
        ports = ["*"]
    if not ports:
        raise ValueError("Missing destination ports")
    ranges = []
    for entry in ports:
        if entry == "*":
            ranges.append((0, 65535))
            continue
        if not re.fullmatch(r"\d{1,5}(?:-\d{1,5})?", entry):
            raise ValueError("Invalid port expression")
        parts = entry.split("-")
        low, high = int(parts[0]), int(parts[-1])
        if not 0 <= low <= high <= 65535:
            raise ValueError("Invalid port bounds")
        ranges.append((low, high))
    # Merge contiguous ranges to identify all-port TCP/UDP permits.
    end = -1
    for low, high in sorted(ranges):
        if low > end + 1:
            break
        end = max(end, high)
    sensitive = {
        p for p in SENSITIVE_PORTS if any(low <= p <= high for low, high in ranges)
    }
    return end == 65535, sensitive if protocol in ("tcp", "6") else set()


def policy_rules(kind, resource):
    # A provider adapter converts standalone/inline resources into rule blocks.
    if kind == "azurerm_network_security_group":
        return blocks(resource.get("security_rule"))
    if kind == "nsxt_policy_security_policy":
        return blocks(resource.get("rule"))
    return [resource]


def rule_checks(platform, rule):
    """Return fixed finding codes/messages, never raw values from a plan."""
    findings = []
    if platform == "azure":
        if str(rule.get("access", "")).lower() not in ("allow", "deny"):
            raise ValueError("Unknown Azure action")
        direction = str(rule.get("direction", "")).lower()
        if direction not in ("inbound", "outbound"):
            raise ValueError("Unknown Azure direction")
        if rule["access"].lower() == "deny" or direction != "inbound":
            return findings
        sources = strings(rule.get("source_address_prefix")) + strings(
            rule.get("source_address_prefixes")
        )
        if rule.get("source_application_security_group_ids"):
            sources.append("unresolved-asg")
        if not sources:
            raise ValueError("Missing Azure source")
        protocol = str(rule.get("protocol", ""))
        if not protocol:
            raise ValueError("Missing Azure protocol")
        services = [
            (
                protocol,
                strings(rule.get("destination_port_range"))
                + strings(rule.get("destination_port_ranges")),
                False,
            )
        ]
    elif platform == "gcp":
        if rule.get("disabled"):
            return findings
        allow = blocks(rule.get("allow"))
        if not allow:
            return findings
        if not rule.get("log_config") and not rule.get("enable_logging"):
            findings.append(
                (
                    "LOGGING_OFF",
                    "MEDIUM",
                    "Firewall allow rule does not indicate logging enabled.",
                )
            )
        direction = str(rule.get("direction") or "INGRESS").upper()
        if direction not in ("INGRESS", "EGRESS"):
            raise ValueError("Unknown GCP direction")
        if direction != "INGRESS":
            return findings
        sources = strings(rule.get("source_ranges"))
        if rule.get("source_tags") or rule.get("source_service_accounts"):
            sources.append("unresolved-identity")
        if not sources:
            raise ValueError("Missing GCP ingress source")
        services = [(str(a["protocol"]), strings(a.get("ports")), True) for a in allow]
    else:
        action = str(rule.get("action") or "ALLOW").upper()
        if rule.get("disabled") or action in ("DROP", "REJECT"):
            return findings
        if action != "ALLOW":
            return [
                (
                    "UNSUPPORTED_ACTION",
                    "UNKNOWN",
                    "NSX action requires manual evaluation.",
                )
            ]
        if not rule.get("logged"):
            findings.append(
                (
                    "LOGGING_OFF",
                    "MEDIUM",
                    "NSX allow rule does not indicate packet logging enabled.",
                )
            )
        if rule.get("sources_excluded"):
            findings.append(
                (
                    "NEGATED_SOURCE",
                    "UNKNOWN",
                    "Negated NSX sources require manual evaluation.",
                )
            )
            return findings
        direction = str(rule.get("direction") or "IN_OUT").upper()
        if direction not in ("IN", "OUT", "IN_OUT"):
            raise ValueError("Unknown NSX direction")
        if direction == "OUT":
            return findings
        sources = strings(rule.get("source_groups")) or ["any"]
        services = []
        # Named service paths are not port definitions; do not guess their contents.
        if rule.get("services"):
            findings.append(
                (
                    "SERVICE_REFERENCE",
                    "UNKNOWN",
                    "NSX service references require resolution.",
                )
            )
        for entry in blocks(rule.get("service_entries")):
            for l4 in blocks(entry.get("l4_port_set_entry")):
                services.append(
                    (str(l4["protocol"]), strings(l4.get("destination_ports")), True)
                )
            if any(value for key, value in entry.items() if key != "l4_port_set_entry"):
                findings.append(
                    (
                        "SERVICE_REFERENCE",
                        "UNKNOWN",
                        "Non-L4 NSX service entry requires manual evaluation.",
                    )
                )
        if not rule.get("services") and not rule.get("service_entries"):
            services = [("any", [], True)]

    broad, unknown = public_source(sources)
    if unknown:
        findings.append(
            (
                "SOURCE_REFERENCE",
                "UNKNOWN",
                "Source tag, group, range or identity requires manual resolution.",
            )
        )
    if broad:
        all_ports, risky = False, set()
        for protocol, ports, empty_is_any in services:
            unrestricted, matching = port_flags(protocol, ports, empty_is_any)
            all_ports |= unrestricted
            risky |= matching
        if all_ports:
            findings.append(
                (
                    "PUBLIC_ALL_PORTS",
                    "HIGH",
                    "Unrestricted source can match all ports or protocols.",
                )
            )
        if risky:
            findings.append(
                (
                    "PUBLIC_SENSITIVE_PORTS",
                    "HIGH",
                    "Unrestricted source can match sensitive TCP ports: "
                    + ", ".join(map(str, sorted(risky))),
                )
            )
        elif not all_ports and services:
            findings.append(
                (
                    "PUBLIC_INGRESS",
                    "MEDIUM",
                    "Unrestricted ingress source; verify business need.",
                )
            )
    return findings


def clean_address(address):
    # Terraform for_each keys can contain sensitive values; suppress index contents.
    return re.sub(r"\[(?:\"(?:\\.|[^\"\\])*\"|[^\]]*)\]", "[*]", str(address))


def validate(plan):
    if not isinstance(plan, dict) or not re.fullmatch(
        r"1\.\d+", str(plan.get("format_version", ""))
    ):
        raise ValueError(
            "Unsupported plan format; expected Terraform major JSON format 1"
        )
    if not isinstance(plan.get("resource_changes"), list):
        raise ValueError("Missing resource_changes; this must be a plan, not state")
    report = dict(
        schema_version=1,
        timestamp=datetime.now(timezone.utc).isoformat(),
        findings=[],
        coverage={"reviewed": 0, "ignored": 0, "unsupported": 0},
    )

    def add(
        address, code, severity, evidence, rule_index=None, comparison="not-compared"
    ):
        advice = {
            "HIGH": "Block automatic approval; verify effective policy and obtain change review.",
            "MEDIUM": "Review business justification, logging and compensating controls.",
            "UNKNOWN": "Resolve missing evidence or extend supported policy coverage before approval.",
        }
        report["findings"].append(
            dict(
                address=address,
                rule_index=rule_index,
                code=code,
                severity=severity,
                evidence=evidence,
                comparison=comparison,
                recommendation=advice[severity],
            )
        )

    if (
        plan.get("errored")
        or plan.get("complete") is False
        or plan.get("deferred_changes")
    ):
        add(
            "plan",
            "INCOMPLETE_PLAN",
            "UNKNOWN",
            "Plan reports errors, incompleteness or deferred changes.",
        )
    for resource in plan["resource_changes"]:
        if resource.get("mode", "managed") != "managed":
            report["coverage"]["ignored"] += 1
            continue
        kind = resource["type"]
        address = clean_address(resource["address"])
        if kind not in SUPPORTED:
            if any(
                marker in kind
                for marker in (
                    "firewall",
                    "security_rule",
                    "security_group",
                    "security_policy",
                    "access_control",
                    "network_acl",
                    "network_policy",
                )
            ):
                report["coverage"]["unsupported"] += 1
                add(
                    address,
                    "UNSUPPORTED_RESOURCE",
                    "UNKNOWN",
                    "Firewall-like resource type is not supported.",
                )
            else:
                report["coverage"]["ignored"] += 1
            continue
        report["coverage"]["reviewed"] += 1
        change = resource["change"]
        actions = change["actions"]
        if actions not in (
            ["no-op"],
            ["create"],
            ["update"],
            ["delete"],
            ["delete", "create"],
            ["create", "delete"],
        ):
            add(
                address,
                "UNSUPPORTED_ACTION",
                "UNKNOWN",
                "Unsupported Terraform change action.",
            )
            continue
        # Both replacement orders contain delete. Removal can weaken security
        # or interrupt connectivity even if the old resource was an allow rule.
        if "delete" in actions:
            add(
                address,
                "POLICY_REMOVAL",
                "HIGH",
                "Firewall resource is scheduled for deletion or replacement; review security and availability.",
            )
        if actions == ["delete"]:
            continue
        after = change.get("after")
        if (
            not isinstance(after, dict)
            or relevant_mask(change.get("after_unknown"), kind)
            or relevant_mask(change.get("after_sensitive"), kind)
        ):
            add(
                address,
                "MASKED_POLICY",
                "UNKNOWN",
                "Policy fields are unknown, sensitive or missing in planned values.",
            )
            continue
        before = change.get("before")
        before_known = isinstance(before, dict) and not relevant_mask(
            change.get("before_sensitive"), kind
        )
        try:
            after_rules = policy_rules(kind, after)
            if kind == "nsxt_policy_security_policy" and after_rules:
                if not after.get("scope"):
                    add(
                        address,
                        "UNSCOPED_POLICY",
                        "HIGH",
                        "NSX policy has no explicit workload scope; review global enforcement impact.",
                    )
                if after.get("stateful") is False:
                    add(
                        address,
                        "STATELESS_POLICY",
                        "MEDIUM",
                        "NSX policy is explicitly stateless; verify return traffic rules.",
                    )
            before_rules = policy_rules(kind, before) if before_known else []
            # A removed or altered deny in an inline policy deserves human review.
            if actions == ["update"] and before_known:

                def is_deny(r):
                    return str(r.get("access") or r.get("action") or "").lower() in (
                        "deny",
                        "drop",
                        "reject",
                    ) or bool(r.get("deny"))

                if any(is_deny(r) and r not in after_rules for r in before_rules):
                    add(
                        address,
                        "DENY_CHANGED",
                        "HIGH",
                        "A prior deny rule was removed or changed.",
                    )
                if any(r.get("disabled") is True for r in after_rules) and not any(
                    r.get("disabled") is True for r in before_rules
                ):
                    add(
                        address,
                        "RULE_DISABLED",
                        "HIGH",
                        "Rule disabled; verify security and availability impact.",
                    )
            for index, rule in enumerate(after_rules):
                old = set()
                # Only compare standalone rules. Inline array indices can reorder,
                # so labeling those findings as newly introduced would be misleading.
                standalone = kind not in (
                    "azurerm_network_security_group",
                    "nsxt_policy_security_policy",
                )
                if standalone and before_known:
                    try:
                        old = {f[0] for f in rule_checks(SUPPORTED[kind], before)}
                    except (TypeError, ValueError, KeyError):
                        before_known = False
                for code, severity, evidence in rule_checks(SUPPORTED[kind], rule):
                    comparison = (
                        ("existing-code" if code in old else "new-code")
                        if standalone and before_known
                        else (
                            "new-resource" if actions == ["create"] else "not-compared"
                        )
                    )
                    add(address, code, severity, evidence, index, comparison)
        except (TypeError, ValueError, KeyError):
            add(
                address,
                "MALFORMED_POLICY",
                "UNKNOWN",
                "Unsupported or malformed rule shape; review original plan securely.",
            )
    if report["coverage"]["reviewed"] == 0:
        add(
            "plan",
            "NO_SUPPORTED_RULES",
            "UNKNOWN",
            "No supported firewall resources were reviewed.",
        )
    report["summary"] = {
        s: sum(f["severity"] == s for f in report["findings"])
        for s in ("HIGH", "MEDIUM", "UNKNOWN")
    }
    return report


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    group = parser.add_mutually_exclusive_group(required=True)
    group.add_argument("--demo", action="store_true")
    group.add_argument("--plan", type=Path, help="Terraform show -json plan file")
    parser.add_argument("--format", choices=["text", "json"], default="text")
    parser.add_argument(
        "--output", type=Path, help="Create new JSON report; never overwrite"
    )
    args = parser.parse_args(argv)
    try:
        path = (
            Path(__file__).parent / "examples/mock-plan.json"
            if args.demo
            else args.plan
        )
        report = validate(json.loads(path.read_text(encoding="utf-8-sig")))
        encoded = json.dumps(report, indent=2)
        if args.output:
            with args.output.open("x", encoding="utf-8") as file:
                file.write(encoded + "\n")
    except (OSError, ValueError, TypeError, KeyError, AttributeError):
        print(
            "Unable to review plan; check JSON format, resource shapes or output path.",
            file=sys.stderr,
        )
        return 2
    if args.format == "json":
        print(encoded)
    else:
        for f in report["findings"]:
            print(f"[{f['severity']}] {f['code']}: {f['address']} - {f['evidence']}")
        print("Coverage:", report["coverage"])
        print("Summary:", report["summary"])
    # Incomplete evidence takes priority; either nonzero code blocks CI approval.
    return 2 if report["summary"]["UNKNOWN"] else 1 if report["findings"] else 0


if __name__ == "__main__":
    raise SystemExit(main())
