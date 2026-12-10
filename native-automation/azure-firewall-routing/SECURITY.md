# Security — Azure Firewall and User-Defined Routing

Authenticate through an authorized Azure CLI / workload identity or GCP ADC /
Workload Identity Federation. Never embed keys, credentials or tokens in source.
Use a reviewed least-privilege provisioning role scoped to the target resources.
Providers are pinned and their lock files include registry checksums. A state backend
is intentionally not selected; use an approved encrypted remote backend with locking
and narrowly scoped permissions for operational work. State and plans can contain
sensitive values. Keep both out of Git. Review cost, quota, routing/IPAM, access
and rollback before any live apply. Mock tests contact no cloud API.
