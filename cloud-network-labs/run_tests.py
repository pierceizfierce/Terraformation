"""Validate provider-free Terraform labs only; never plan live infrastructure."""
import argparse
from pathlib import Path
import subprocess
import sys

ROOT = Path(__file__).resolve().parent

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--terraform", default="terraform", help="Terraform executable")
    args = parser.parse_args()
    labs = sorted(ROOT.glob("*/*/main.tf"))
    if len(labs) < 60:
        print(f"Expected at least 60 labs, found {len(labs)}", file=sys.stderr)
        return 1
    failures = []
    for config in labs:
        lab = config.parent
        # Existing fixtures are intentionally provider-free and test plans only.
        # Reject unexpected configuration files, resources, providers and apply tests.
        expected = {config, lab / "tests" / "acceptance.tftest.hcl"}
        hcl_files = set(lab.rglob("*.tf")) | set(lab.rglob("*.tf.json")) | set(lab.rglob("*.tftest.hcl")) | set(lab.rglob("*.tftest.json"))
        if hcl_files != expected:
            failures.append(f"{lab.name}: unexpected Terraform configuration set")
            continue
        # Parse HCL via Terraform's native parser during validation; additionally
        # constrain this offline test runner to the established fixture format.
        import re
        config_text = config.read_text(encoding="utf-8")
        test_text = (lab / "tests" / "acceptance.tftest.hcl").read_text(encoding="utf-8")
        forbidden = r'(?im)^\s*(resource|data|provider|module|backend|cloud|import|provisioner|ephemeral)\b'
        if re.search(forbidden, config_text) or re.search(forbidden, test_text):
            failures.append(f"{lab.name}: non-offline block detected")
            continue
        # All test runs must explicitly specify plan. No default apply mode.
        runs = re.findall(r'(?m)^\s*run\s+"[^"]+"\s*\{', test_text)
        plans = re.findall(r'(?m)^\s*command\s*=\s*plan\s*$', test_text)
        if not runs or len(runs) != len(plans):
            failures.append(f"{lab.name}: test is not explicitly plan-only")
            continue
        commands = [
            ["fmt", "-check", "-recursive"],
            ["init", "-backend=false", "-input=false", "-no-color"],
            ["validate", "-no-color"],
            ["test", "-no-color"],
        ]
        for command in commands:
            try:
                result = subprocess.run([args.terraform, *command], cwd=lab,
                                        capture_output=True, text=True, timeout=120,
                                        check=False)
            except (OSError, subprocess.TimeoutExpired) as exc:
                failures.append(f"{lab.name}: {type(exc).__name__}")
                break
            if result.returncode:
                failures.append(f"{lab.name}: {command[0]} failed\n"
                                f"{result.stdout}{result.stderr}")
                break
        print(f"Checked {lab.relative_to(ROOT)}", flush=True)
    print(f"Labs: {len(labs)}; failures: {len(failures)}")
    for message in failures:
        print(message, file=sys.stderr)
    return int(bool(failures))

if __name__ == "__main__":
    raise SystemExit(main())
