"""Extract Terraform output values from a saved provider-free JSON plan."""
import argparse
import json
from pathlib import Path


def render(plan, destination):
    values=plan["planned_values"]["outputs"]
    rules=json.loads(values["prometheus_rules"]["value"])
    dashboard=json.loads(values["grafana_dashboard"]["value"])
    if not rules["groups"] or not dashboard["panels"]:
        raise ValueError("Empty monitoring configuration")
    # JSON is YAML-compatible for Prometheus rule loading. Use exclusive writes
    # so an existing operational dashboard/rule file is never overwritten.
    destination.mkdir(parents=True,exist_ok=True)
    for filename,value in (("prometheus-rules.yml",rules),("grafana-dashboard.json",dashboard)):
        with (destination/filename).open("x",encoding="utf-8") as f:
            json.dump(value,f,indent=2)
            f.write("\n")


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--plan",type=Path,required=True)
    p.add_argument("--destination",type=Path,required=True)
    a=p.parse_args()
    render(json.loads(a.plan.read_text(encoding="utf-8-sig")),a.destination)


if __name__=="__main__":
    main()
