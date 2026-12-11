# Azure-to-GCP HA VPN with BGP


   Native two-phase site-to-site configuration based on Google's two-tunnel
Azure active-active guidance. It creates a GCP HA VPN gateway, external
gateway definition for the existing Azure gateway, Cloud Router, two IKEv2
tunnels, router interfaces and BGP peers; phase two creates the corresponding
Azure Local Network Gateways and VPN connections.

Prerequisites: existing Azure active-active route-based BGP-enabled VPN gateway
in the documented compatible SKU, its two interface public IPs and custom APIPA
BGP IPs (169.254.21.2 and 169.254.22.2), existing GCP VPC and enabled APIs,
authorized identity on both clouds, non-overlapping network ranges, and
approved IPv4 advertisements/security policies. Mock Azure/GCP gateway public
IPs use documentation-only ranges 192.0.2.0/24 and 198.51.100.0/24.
GCP peers are 169.254.21.1/30 and 169.254.22.1/30, GCP ASN 64514
and Azure ASN 65515 by default. Verify gateway interface ordering and
BGP addressing against the actual Azure configuration. This module does not
create or change the existing Azure VPN gateway. Ensure its features match.

Phase one: keep gcp_gateway_public_ips null and review/apply only after approval;
tunnels will not be established until phase two. Read the gcp_gateway_interfaces
output and independently verify the IPs and interface IDs against GCP.
Phase two: supply those two real external IPs in interface-ID order in the
protected variable file and review the second plan. Preserve that value on
subsequent runs; setting it back to null proposes removing Azure connections.
Supply two unique high-entropy PSKs through a protected secret-injection process
(TF_VAR_shared_keys JSON keyed 0 and 1). Do not store real PSKs in examples,
Git, shell history, or terminal transcripts. Terraform state contains PSKs
even when marked sensitive; use encrypted restricted state. Coordinate IKE/IPsec
cipher compatibility and BGP advertisement policy with both owners.
GCP advertises only the configured prefix set; Azure route propagation still
requires separate review. Verify both IKE/IPsec tunnels, BGP and intended routes,
bidirectional packet tests and failover before accepting service. Do not assume
redundancy or an SLA from deployment alone.

Official topology: https://docs.cloud.google.com/network-connectivity/docs/vpn/tutorials/create-ha-vpn-connections-google-cloud-azure

   ## Offline validation

   ```bash
   terraform init -backend=false
   terraform fmt -check -recursive
   terraform validate
   terraform test
   ```

   Tests use pinned signed providers in mocked plan mode. No real cloud resources
   or credentials were used. Create a separate private variable file from
   lab.example.tfvars only after replacing fictional values and reviewing
   address plan, quota, cost, authentication, and rollback. Review terraform plan
   before any explicitly approved apply. Never share state or saved plans.
