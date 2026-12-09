locals {
  # Keep network IDs and gateway IPs consistent by deriving .1 from each CIDR.
  gateway_cidrs = { for tier, cidr in var.tier_networks : tier => "${cidrhost(cidr, 1)}/24" }
  workload_ips  = { for tier, cidr in var.tier_networks : tier => cidrhost(cidr, 10) }
  # The approved optional infrastructure source networks must not overlap workloads.
  admin_network = "${join(".", slice(split(".", split("/", var.admin_cidr)[0]), 0, 3))}.0/24"
}

# An isolated distributed Tier-1 routes east-west between the three segments.
# An existing Tier-0 can provide north-south transit only after explicit opt-in.
resource "nsxt_policy_tier1_gateway" "lab" {
  display_name              = "${var.lab_name}-t1"
  description               = "Isolated three-tier microsegmentation lab"
  tier0_path                = var.enable_tier0_uplink ? var.tier0_gateway_path : null
  route_advertisement_types = var.enable_tier0_uplink ? ["TIER1_CONNECTED"] : []
  enable_firewall           = true
  ha_mode                   = "NONE"

  lifecycle {
    precondition {
      condition     = var.approve_lab_plan
      error_message = "Lab plan acknowledgement required. Use mock tests by default; never apply to production."
    }
    precondition {
      condition     = !contains(values(var.tier_networks), var.client_cidr) && !contains(values(var.tier_networks), local.admin_network) && local.admin_network != var.client_cidr
      error_message = "Client, jump host and workload networks must remain distinct."
    }
  }
}

# For_each creates one overlay segment per tier. No DHCP or VMs are created;
# guest IPs in outputs are a sample static IP plan for a separate VM deployment.
resource "nsxt_policy_segment" "tier" {
  for_each = var.tier_networks

  display_name        = "${var.lab_name}-${each.key}"
  description         = "Dedicated ${each.key} overlay network"
  transport_zone_path = var.overlay_transport_zone_path
  connectivity_path   = nsxt_policy_tier1_gateway.lab.path

  subnet {
    cidr = local.gateway_cidrs[each.key]
  }
}

# Segment membership groups provide the DFW application scope. Unlike an
# IP-only group, these contain actual segment policy paths for enforcement.
resource "nsxt_policy_group" "tier" {
  for_each = nsxt_policy_segment.tier

  display_name = "${var.lab_name}-grp-${each.key}"
  description  = "Membership follows the dedicated lab segment"
  criteria {
    path_expression {
      member_paths = [each.value.path]
    }
  }

  lifecycle {
    create_before_destroy = true
  }
}
