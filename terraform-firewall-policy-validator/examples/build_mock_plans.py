"""Generate synthetic Terraform plan JSON. No providers or credentials needed."""

import json
from pathlib import Path

# Fictional lab data: never use real production addresses or resource identifiers.
ADMIN_SUBNET = "10.80.20.0/24"
GCP_VPC = "atlas-demo-vpc"
GCP_DB_SUBNET = "10.90.30.0/24"
NSX_WEB_SUBNET = "10.70.10.0/24"
NSX_SCOPE = ["/infra/domains/default/groups/atlas-demo-workloads"]
ANY_V4 = "0.0.0.0/0"
ANY_V6 = "::/0"


def change(kind, name, before, after, actions, unknown=None):
    return dict(
        address=f"{kind}.{name}",
        mode="managed",
        type=kind,
        name=name,
        change=dict(
            actions=actions,
            before=before,
            after=after,
            after_unknown=unknown or {},
            before_sensitive={},
            after_sensitive={},
        ),
    )


def azure(source):
    return dict(
        access="Allow",
        direction="Inbound",
        protocol="Tcp",
        source_address_prefix=source,
        destination_port_ranges=["22", "3389"],
        destination_address_prefix="10.80.10.0/24",
        priority=200,
    )


def gcp(source):
    return dict(
        network=GCP_VPC,
        direction="INGRESS",
        disabled=False,
        source_ranges=[source],
        allow=[dict(protocol="tcp", ports=["5432"])],
        destination_ranges=[GCP_DB_SUBNET],
        log_config=[dict(metadata="INCLUDE_ALL_METADATA")],
    )


def nsx_rule(source, action="ALLOW"):
    return dict(
        display_name="web-api",
        source_groups=[source],
        destination_groups=["10.70.20.0/24"],
        action=action,
        direction="IN_OUT",
        disabled=False,
        logged=True,
        service_entries=[
            dict(l4_port_set_entry=[dict(protocol="TCP", destination_ports=["8443"])])
        ],
    )


def plan(resources):
    return dict(
        format_version="1.2",
        terraform_version="1.12.2",
        complete=True,
        errored=False,
        resource_changes=resources,
    )


def build():
    safe = [
        change(
            "azurerm_network_security_rule",
            "approved_admin",
            None,
            azure(ADMIN_SUBNET),
            ["create"],
        ),
        change(
            "google_compute_firewall",
            "private_database",
            None,
            gcp(ADMIN_SUBNET),
            ["create"],
        ),
        change(
            "nsxt_policy_security_policy",
            "lab_app",
            None,
            {
                "scope": NSX_SCOPE,
                "stateful": True,
                "rule": [nsx_rule(NSX_WEB_SUBNET), nsx_rule(ANY_V4, "DROP")],
            },
            ["create"],
        ),
    ]
    risky_gcp = gcp(ANY_V6)
    risky_gcp["log_config"] = []
    risky = [
        change(
            "azurerm_network_security_rule",
            "approved_admin",
            azure(ADMIN_SUBNET),
            azure("*"),
            ["update"],
        ),
        change(
            "google_compute_firewall",
            "private_database",
            gcp(ADMIN_SUBNET),
            risky_gcp,
            ["update"],
        ),
        change(
            "nsxt_policy_security_policy",
            "lab_app",
            {
                "scope": NSX_SCOPE,
                "stateful": True,
                "rule": [nsx_rule(NSX_WEB_SUBNET), nsx_rule(ANY_V4, "DROP")],
            },
            {"scope": NSX_SCOPE, "stateful": True, "rule": [nsx_rule(ANY_V4)]},
            ["update"],
        ),
        change(
            "nsxt_policy_security_policy_rule",
            "unknown_service",
            None,
            {"action": "ALLOW", "source_groups": [ANY_V4], "logged": True},
            ["create"],
            {"services": True},
        ),
        change(
            "azurerm_network_security_rule",
            "legacy_deny",
            {"access": "Deny", "direction": "Inbound"},
            None,
            ["delete"],
        ),
    ]
    return plan(safe), plan(risky)


if __name__ == "__main__":
    clean, risky = build()
    for name, value in (("clean-plan.json", clean), ("mock-plan.json", risky)):
        (Path(__file__).parent / name).write_text(
            json.dumps(value, indent=2) + "\n", encoding="utf-8"
        )
