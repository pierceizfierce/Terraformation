# Security

The default root is provider-free and creates only output values. No credentials, external addresses, monitoring servers, cloud network changes or outbound notifications. Native cloud root is explicitly opt-in and uses approved provider-native authentication. Do not add passwords, service account JSON keys or notification webhooks to Terraform variables. Use scoped identities that can manage only approved monitoring resources, not network infrastructure. Do not disable TLS verification to accommodate local provider handshake errors.

Terraform plan/state artifacts can contain sensitive values. Protect them locally and in CI; never commit real plans, states or credentials. Example generated JSON uses fictional values. Restrict Prometheus/Grafana to approved private access with TLS, authenticated datasource connections and role-based access. Verify log and metric retention, notification recipients, quotas and costs. Do not expose metrics publicly; topology data can be sensitive.

Alerting is a review/response mechanism, not remediation. Validate existing gateway metric dimensions, expected time series, delay, stale data and failure behavior before creating operational alerts. Review deployment/change approvals; rollback only the approved monitoring policies after confirming ownership, not the monitored gateways. No automated apply or destroy.
