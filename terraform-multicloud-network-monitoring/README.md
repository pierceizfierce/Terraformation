# Multi-Cloud Network Monitoring with Terraform

Observability-as-code for Azure and Google Cloud network services. This repository has two independent Terraform roots: a provider-free demonstration that generates monitoring artifacts, and an opt-in native cloud alert design.

```text
Azure VPN Gateway ---- Azure Monitor BGP alert
GCP HA VPN ----------- Cloud Monitoring tunnel alerts
                  hybrid telemetry
                        |
                 Prometheus ingest
                        |
            Terraform-generated rules
                        |
              Terraform-generated Grafana dashboard
```

## Default offline root (recommended)

Terraform 1.7+; tested with 1.12.2. Python 3.11+ for artifact extraction. No external providers or credentials required.

```powershell
terraform fmt -check -recursive
terraform init -backend=false -input=false
terraform validate
terraform test
terraform plan '-input=false' '-out=demo.tfplan'
terraform show -json demo.tfplan | Set-Content -Encoding utf8 demo.plan.json
python render.py --plan demo.plan.json --destination generated
```

The plan only sets output values; no infrastructure resources exist in this root. No apply is needed. On Linux/macOS, substitute terraform show -json demo.tfplan > demo.plan.json. The render utility writes a Prometheus YAML-compatible JSON file and a Classic Grafana dashboard JSON, without overwriting existing files. The generated examples are already included under examples/generated/ and contain fictional values.

## Terraform variables and rules

- expected_paths: azure-gcp-primary, azure-gcp-secondary, azure-branch
- latency_warn_ms: 100
- loss_warn_percent: 2
- stale_seconds: 300
- datasource_uid: atlas-lab-prometheus

The main.tf locals produce six common alert rules plus one absent-series rule per explicitly expected path. Alerts use hold durations (2m or 5m) to reduce noise. The dashboard includes status, RTT, loss and telemetry age. A missing series is not healthy. Stale timestamps are distinct from a failed path.

## Integrate with actual monitoring

The companion hybrid-network-health-monitor exports these gauges: hybrid_path_state (0 healthy, 1 degraded, 2 critical, 3 unknown), hybrid_sample_timestamp_seconds, hybrid_path_latency_ms and hybrid_path_loss_percent with path label. Use an approved textfile exporter or another authenticated metric ingestion bridge that preserves names and labels. This repo does not start Prometheus, Grafana, Alertmanager or an exporter. The historical mock metrics contain old timestamps and will deliberately trigger freshness checks in a real Prometheus instance.

An authorized monitoring administrator can validate generated rules with promtool check rules examples/generated/prometheus-rules.yml, then configure Prometheus rule_files and its approved scrape target. Import the dashboard into an existing Grafana instance with the configured datasource UID. Confirm metric availability, query behavior, alert firing and recovery; verify notification routing separately. No notifications are configured or sent by the offline root. Prometheus/Grafana runtime was not started or tested locally.

## Optional native cloud module (native-cloud/)

This independent root creates actual supported Terraform alert resources when explicitly enabled. It defaults to count/for_each zero. Mock values include:

- Azure subscription 11111111-2222-4333-8444-555555555555
- Resource group atlas-network-monitoring-rg, gateway atlas-vpn-gateway
- BGP peers 169.254.21.2 and 169.254.22.2
- GCP project atlas-network-lab, tunnels atlas-azure-primary and atlas-azure-secondary

Azure: azurerm_monitor_metric_alert scoped to the existing VPN Gateway; BgpPeerStatus Average < 1 across a 15-minute window, evaluated every 5 minutes and split by peer/instance dimensions. Validate actual eligible peer/instance pairs in your gateway diagnostics; not every combination may be meaningful. Missing Azure metric samples are not handled by this native threshold alone; central freshness rules provide a separate signal.

GCP: one google_monitoring_alert_policy per named tunnel. vpn.googleapis.com/tunnel_established on vpn_gateway; 300-second minimum alignment and 300-second retest window, or 600-second absence condition. Missing-data behavior has platform limitations and previously observed series requirements; verify separately. No claims about exact incident timing.

Optional existing Azure action groups and GCP notification channel identifiers default empty. No contact information, credentials, public endpoints, secrets or automatic provider registration included. Native alert resources require an approved Terraform identity authorized to manage monitoring policies, existing gateways/tunnels, enabled provider APIs, approved monitoring resource group, and read access to metric definitions. Review plan, quotas, costs, notification routing and rollback before using real values. Never apply the mock values. There is no apply command or automation in this repository.

For syntax/schema checks and mock tests only, from native-cloud/:
```shell
terraform init -backend=false -input=false
terraform validate
terraform test
```

The provider versions are pinned (AzureRM 4.67.0, Google 7.9.0). Both signed providers installed successfully on Windows, but schema validation failed because Terraform's local provider RPC TLS handshake did not trust the certificate. Native tests could not execute; Linux CI provides an independent future schema/mock check. Root Terraform validate, fmt, all four root tests, plan generation and artifact extraction passed locally. No cloud resources accessed or deployed.

## References

- [Azure VPN Gateway metric definitions](https://learn.microsoft.com/en-us/azure/azure-monitor/reference/supported-metrics/microsoft-network-virtualnetworkgateways-metrics)
- [Azure BGP troubleshooting and threshold](https://learn.microsoft.com/en-us/troubleshoot/azure/vpn-gateway/vpn-gateway-troubleshoot-bgp)
- [AzureRM metric alert](https://registry.terraform.io/providers/hashicorp/azurerm/4.67.0/docs/resources/monitor_metric_alert)
- [GCP Cloud VPN metrics](https://cloud.google.com/network-connectivity/docs/vpn/how-to/viewing-logs-metrics)
- [Google monitoring alert policy](https://registry.terraform.io/providers/hashicorp/google/7.9.0/docs/resources/monitoring_alert_policy)
- [Prometheus alert rules](https://prometheus.io/docs/prometheus/latest/configuration/alerting_rules/)
- [Grafana Classic JSON model](https://grafana.com/docs/grafana/latest/visualizations/dashboards/build-dashboards/view-dashboard-json-model/)
