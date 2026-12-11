# Azure VPN Network Monitoring


   Creates two Azure Monitor metric alerts on one approved existing VNet VPN
gateway, using the documented TunnelIngressPacketDropCount and
TunnelEgressPacketDropCount metrics. Total aggregation over five minutes,
evaluated every minute; severity 2, threshold default 100 (illustrative).
Filter/split by ConnectionName, RemoteIP and Instance dimensions.
Notifications target an existing approved action group; this project creates
no recipients, webhooks or automatic remediation. The resource group, VPN
gateway and action group must exist in the selected subscription. Review actual
metric dimension availability, threshold baseline, alert volume and cost.
Test a non-disruptive alert signal in an approved test environment; correlate
packet drop alerts with tunnel state, BGP, routes and traffic counters.
Metric reference: https://learn.microsoft.com/en-us/azure/azure-monitor/reference/supported-metrics/microsoft-network-virtualnetworkgateways-metrics

   ## Validate offline
   ```bash
   terraform init -backend=false
   terraform fmt -check -recursive
   terraform validate
   terraform test
   ```
   Provider-backed schema validation and mocked plan tests use no cloud credentials.
   The sample variable file contains fictional targets, and Kubernetes mock context
   points to an unreachable documentation address without credentials. Do not
   use it for a live plan. Prepare a private variable file with real authorized
   targets, review Terraform plan, state configuration and change control.
   A real plan can access remote APIs; only explicit operator-approved apply may
   change infrastructure. No live deployment was tested.
