import json
import unittest
from copy import deepcopy
from pathlib import Path
from tempfile import TemporaryDirectory
from contextlib import redirect_stdout, redirect_stderr
from io import StringIO
import validate as v

EXAMPLES = Path(v.__file__).parent / "examples"


def plan(kind, after, before=None, actions=None, unknown=None, sensitive=None):
    return {
        "format_version": "1.2",
        "resource_changes": [
            {
                "address": kind + ".mock",
                "type": kind,
                "change": {
                    "actions": actions or ["create"],
                    "before": before,
                    "after": after,
                    "after_unknown": unknown or {},
                    "after_sensitive": sensitive or {},
                },
            }
        ],
    }


def azure(source="*", protocol="Tcp", ports="22"):
    return dict(
        access="Allow",
        direction="Inbound",
        protocol=protocol,
        source_address_prefix=source,
        destination_port_range=ports,
    )


class Tests(unittest.TestCase):
    def check(self, kind, after, **kwargs):
        return v.validate(plan(kind, after, **kwargs))["findings"]

    def test_clean_fixture(self):
        report = v.validate(json.loads((EXAMPLES / "clean-plan.json").read_text()))
        self.assertEqual(report["summary"], dict(HIGH=0, MEDIUM=0, UNKNOWN=0))

    def test_risky_fixture(self):
        report = v.validate(json.loads((EXAMPLES / "mock-plan.json").read_text()))
        self.assertEqual(report["summary"], dict(HIGH=4, MEDIUM=2, UNKNOWN=1))

    def test_ipv6_and_split_ranges(self):
        self.assertTrue(v.public_source(["::/0"])[0])
        self.assertTrue(v.public_source(["0.0.0.0/1", "128.0.0.0/1"])[0])
        self.assertFalse(v.public_source(["10.0.0.0/8"])[0])

    def test_azure_port_ranges(self):
        findings = self.check("azurerm_network_security_rule", azure(ports="20-24"))
        self.assertEqual(findings[0]["code"], "PUBLIC_SENSITIVE_PORTS")
        self.assertIn("22", findings[0]["evidence"])

    def test_azure_all_ports(self):
        findings = self.check(
            "azurerm_network_security_rule", azure("Internet", "*", "*")
        )
        self.assertEqual(
            {f["code"] for f in findings},
            {"PUBLIC_ALL_PORTS", "PUBLIC_SENSITIVE_PORTS"},
        )

    def test_azure_inline(self):
        findings = self.check(
            "azurerm_network_security_group", {"security_rule": [azure()]}
        )
        self.assertEqual(findings[0]["rule_index"], 0)

    def test_azure_asg_unknown(self):
        rule = azure()
        rule.pop("source_address_prefix")
        rule["source_application_security_group_ids"] = ["/mock/asg"]
        self.assertEqual(
            self.check("azurerm_network_security_rule", rule)[0]["severity"], "UNKNOWN"
        )

    def test_gcp_omitted_ports(self):
        findings = self.check(
            "google_compute_firewall",
            {
                "source_ranges": ["::/0"],
                "allow": [{"protocol": "6"}],
                "log_config": [{}],
            },
        )
        self.assertEqual(
            {f["code"] for f in findings},
            {"PUBLIC_ALL_PORTS", "PUBLIC_SENSITIVE_PORTS"},
        )

    def test_gcp_disabled_and_deny(self):
        rule = {
            "source_ranges": ["0.0.0.0/0"],
            "allow": [{"protocol": "all"}],
            "disabled": True,
        }
        self.assertFalse(self.check("google_compute_firewall", rule))
        self.assertFalse(
            self.check("google_compute_firewall", {"deny": [{"protocol": "all"}]})
        )

    def test_nsx_service_reference_and_negation(self):
        base = {
            "source_groups": [],
            "services": ["/infra/services/custom"],
            "logged": True,
        }
        self.assertIn(
            "SERVICE_REFERENCE",
            {f["code"] for f in self.check("nsxt_policy_security_policy_rule", base)},
        )
        base["sources_excluded"] = True
        self.assertIn(
            "NEGATED_SOURCE",
            {f["code"] for f in self.check("nsxt_policy_security_policy_rule", base)},
        )

    def test_nsx_any_source_any_service(self):
        self.assertIn(
            "PUBLIC_ALL_PORTS",
            {
                f["code"]
                for f in self.check(
                    "nsxt_policy_security_policy_rule",
                    {"action": "ALLOW", "logged": True},
                )
            },
        )

    def test_unknown_relevant_not_id(self):
        self.assertEqual(
            self.check(
                "azurerm_network_security_rule",
                azure(),
                unknown={"source_address_prefix": True},
            )[0]["code"],
            "MASKED_POLICY",
        )
        self.assertEqual(
            self.check("azurerm_network_security_rule", azure(), unknown={"id": True})[
                0
            ]["code"],
            "PUBLIC_SENSITIVE_PORTS",
        )

    def test_nested_sensitive(self):
        findings = self.check(
            "azurerm_network_security_group",
            {"security_rule": [azure("secret-value")]},
            sensitive={"security_rule": [{"source_address_prefix": True}]},
        )
        self.assertEqual(findings[0]["code"], "MASKED_POLICY")
        self.assertNotIn("secret-value", json.dumps(findings))

    def test_deletion_and_replacement(self):
        for actions in (["delete"], ["delete", "create"], ["create", "delete"]):
            with self.subTest(actions=actions):
                self.assertIn(
                    "POLICY_REMOVAL",
                    {
                        f["code"]
                        for f in self.check(
                            "azurerm_network_security_rule",
                            None if actions == ["delete"] else azure(),
                            actions=actions,
                        )
                    },
                )

    def test_deny_change(self):
        old = {"rule": [{"action": "DROP", "logged": True}]}
        findings = self.check(
            "nsxt_policy_security_policy", {"rule": []}, before=old, actions=["update"]
        )
        self.assertIn("DENY_CHANGED", {f["code"] for f in findings})

    def test_regression_label(self):
        findings = self.check(
            "azurerm_network_security_rule",
            azure(),
            before=azure("10.0.0.0/24"),
            actions=["update"],
        )
        self.assertEqual(findings[0]["comparison"], "new-code")

    def test_noop_existing(self):
        findings = self.check(
            "azurerm_network_security_rule", azure(), before=azure(), actions=["no-op"]
        )
        self.assertEqual(findings[0]["comparison"], "existing-code")

    def test_unsupported_and_no_coverage(self):
        findings = self.check("aws_security_group", {})
        self.assertEqual(
            {f["code"] for f in findings},
            {"UNSUPPORTED_RESOURCE", "NO_SUPPORTED_RULES"},
        )

    def test_nsx_unscoped_and_stateless(self):
        findings = self.check(
            "nsxt_policy_security_policy",
            {"stateful": False, "rule": [{"action": "DROP"}]},
        )
        self.assertEqual(
            {f["code"] for f in findings}, {"UNSCOPED_POLICY", "STATELESS_POLICY"}
        )

    def test_incomplete(self):
        p = plan("azurerm_network_security_rule", azure("10.0.0.0/24"))
        p["complete"] = False
        self.assertIn("INCOMPLETE_PLAN", {f["code"] for f in v.validate(p)["findings"]})

    def test_invalid_state(self):
        with self.assertRaises(ValueError):
            v.validate({"format_version": "1.0", "values": {}})

    def test_redact_address_index(self):
        self.assertEqual(
            v.clean_address(
                'module.branch["secret"].azurerm_network_security_rule.x[2]'
            ),
            "module.branch[*].azurerm_network_security_rule.x[*]",
        )

    def test_cli_output_no_overwrite(self):
        with (
            TemporaryDirectory() as tmp,
            redirect_stdout(StringIO()),
            redirect_stderr(StringIO()),
        ):
            path = Path(tmp) / "out.json"
            self.assertEqual(
                v.main(
                    ["--plan", str(EXAMPLES / "clean-plan.json"), "--output", str(path)]
                ),
                0,
            )
            old = path.read_text()
            self.assertEqual(v.main(["--demo", "--output", str(path)]), 2)
            self.assertEqual(path.read_text(), old)
            self.assertEqual(v.main(["--demo"]), 2)
