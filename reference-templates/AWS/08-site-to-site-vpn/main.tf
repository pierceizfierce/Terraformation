# Requires existing customer gateway and TGW. AWS-generated PSKs can be stored in state; restrict and encrypt state. Confirm both tunnels, BGP and customer device parameters. CIDR selectors are not a firewall.
resource "aws_vpn_connection" "example" {
  count                    = var.enable_lab ? 1 : 0
  customer_gateway_id      = var.customer_gateway_id
  transit_gateway_id       = var.transit_gateway_id
  type                     = "ipsec.1"
  static_routes_only       = false
  local_ipv4_network_cidr  = var.local_cidr
  remote_ipv4_network_cidr = var.remote_cidr
  tunnel1_ike_versions     = ["ikev2"]
  tunnel2_ike_versions     = ["ikev2"]
  tags                     = merge(var.tags, { Name = var.name })
}
