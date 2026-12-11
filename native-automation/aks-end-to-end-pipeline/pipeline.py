"""Operator-driven AKS workflow: plan infrastructure, render, deploy, then verify."""
import argparse
import json
from pathlib import Path
import subprocess
import sys

def parse(argv=None):
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("stage", choices=["render", "plan-cluster", "plan-pool", "check-app",
                                    "deploy-app", "verify"])
    p.add_argument("--workspace-root", required=True, type=Path,
                   help="Parent directory containing all three repositories.")
    p.add_argument("--namespace", default="atlas-demo")
    p.add_argument("--name", default="web")
    p.add_argument("--image", default="registry.example.invalid/team/web:v1")
    p.add_argument("--context")
    p.add_argument("--confirm-context")
    p.add_argument("--kubeconfig", type=Path)
    p.add_argument("--var-file", type=Path, help="Private Terraform variables file.")
    p.add_argument("--terraform", default="terraform")
    p.add_argument("--ansible-playbook", default="ansible-playbook")
    args = p.parse_args(argv)
    if args.stage.startswith("plan-") and not (args.var_file and args.var_file.is_file()):
        p.error("Infrastructure plan requires an explicit existing --var-file.")
    if args.stage in {"check-app", "deploy-app", "verify"}:
        if not args.context or not (args.kubeconfig and args.kubeconfig.is_file()):
            p.error("Live Kubernetes stages require --context and an existing --kubeconfig.")
    if args.stage == "deploy-app" and args.context != args.confirm_context:
        p.error("Deployment requires --confirm-context exactly matching --context.")
    return args

def commands(a):
    # All paths derive from the caller's workspace, never a hardcoded NAS drive.
    root = a.workspace_root.resolve()
    terraform = root / "Terraformation" / "native-automation"
    ansible = root / "Ansible-Playbook" / "kubernetes-native"
    python = root / "Burmese" / "kubernetes-native"
    if a.stage.startswith("plan-"):
        target = terraform / ("azure-aks-cluster" if a.stage == "plan-cluster" else "azure-aks-node-pool")
        return [(target, [a.terraform, "init", "-input=false"]),
                (target, [a.terraform, "plan", "-input=false", "-var-file", str(a.var_file.resolve())])]
    if a.stage == "verify":
        return [(python, [sys.executable, "-B", "-m", "service_connectivity_analyzer",
                         "--namespace", a.namespace, "--name", a.name, "--context",
                         a.context, "--kubeconfig", str(a.kubeconfig.resolve())])]
    values = {"target_namespace": a.namespace, "app_name": a.name, "image": a.image}
    if a.stage == "render":
        values["run_mode"] = "render"
    else:
        values.update(run_mode="check" if a.stage == "check-app" else "apply",
                      kube_context=a.context, kubeconfig_path=str(a.kubeconfig.resolve()),
                      confirm_context=a.confirm_context or "")
    cmd = [a.ansible_playbook, "-i", "localhost,", "application-deployment/deploy.yml",
           "-e", json.dumps(values)]
    if a.stage == "check-app":
        cmd.append("--check")
    if a.stage == "deploy-app":
        # Stop on deployment failure; verify API endpoint readiness only after a successful rollout.
        return [(ansible, cmd), (python, [sys.executable, "-B", "-m", "service_connectivity_analyzer",
                 "--namespace", a.namespace, "--name", a.name, "--context", a.context,
                 "--kubeconfig", str(a.kubeconfig.resolve())])]
    return [(ansible, cmd)]

def execute(a):
    for cwd, command in commands(a):
        if not cwd.is_dir():
            print(f"Required project directory missing: {cwd}", file=sys.stderr)
            return 2
        try:
            # Invoke argument lists (not shell strings), enforce timeouts, and stop on failure.
            completed = subprocess.run(command, cwd=cwd, check=False, timeout=900)
        except (OSError, subprocess.TimeoutExpired):
            print("Tool missing or timed out. Inspect the stage before retrying.", file=sys.stderr)
            return 2
        if completed.returncode:
            print(f"Stage stopped with exit {completed.returncode}; no later stage attempted.", file=sys.stderr)
            return 2
    return 0

if __name__ == "__main__":
    raise SystemExit(execute(parse()))
