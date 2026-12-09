# Design walkthrough

1. modules/design validates a fictional storage account name and /16 VNet, then derives workload and private endpoint /24 subnets.
2. Offline outputs show public access and shared key disabled, expected DNS zone and an illustrative IP (not a reservation).
3. Native resources create the resource group, VNet and subnets. Endpoint subnet NSG policies enable filtering, permitting only workload HTTPS inbound before a deny.
4. Blob Storage uses OAuth-oriented settings, minimum TLS 1.2 and no anonymous public access. No data-plane container is created.
5. Private Link connection targets the blob subresource; a private DNS zone group manages the actual endpoint A record. VNet link supports private resolution.
6. Actual allocated endpoint IP is a native output. Do not hardcode the illustrative .10 address in production.

## Troubleshooting exercise
From an approved workload resolve the standard FQDN, validate it resolves to the actual private IP, verify TCP/443 and TLS, then authorized OAuth. Compare NSG and private endpoint connection status. On-prem clients need approved private routing plus conditional forwarding; no resolver/VPN is provisioned.
