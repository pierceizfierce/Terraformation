# Rules are ordered: explicit permits first, catch-all drop last.
# Policy scope limits enforcement to the three newly created workload groups.
# Existing higher-priority NSX policies or exclusions can affect enforcement.
resource "nsxt_policy_security_policy" "application" {
  display_name = "${var.lab_name}-microsegmentation"
  description  = "Stateful least-privilege web/app/db policy"
  category     = "Application"
  stateful     = true
  tcp_strict   = true
  scope        = [for tier in ["web", "app", "db"] : nsxt_policy_group.tier[tier].path]

  # Optional hybrid clients can reach the web service only.
  rule {
    display_name       = "approved-clients-to-web"
    source_groups      = [var.client_cidr]
    destination_groups = [nsxt_policy_group.tier["web"].path]
    action             = "ALLOW"
    logged             = true
    service_entries {
      l4_port_set_entry {
        protocol          = "TCP"
        destination_ports = ["443"]
      }
    }
  }

  # Web tier talks only to the application API port. No direct database access.
  rule {
    display_name       = "web-to-app-api"
    source_groups      = [nsxt_policy_group.tier["web"].path]
    destination_groups = [nsxt_policy_group.tier["app"].path]
    action             = "ALLOW"
    logged             = true
    service_entries {
      l4_port_set_entry {
        protocol          = "TCP"
        destination_ports = ["8443"]
      }
    }
  }

  # Application tier alone can initiate PostgreSQL connections to the DB tier.
  rule {
    display_name       = "app-to-db-postgresql"
    source_groups      = [nsxt_policy_group.tier["app"].path]
    destination_groups = [nsxt_policy_group.tier["db"].path]
    action             = "ALLOW"
    logged             = true
    service_entries {
      l4_port_set_entry {
        protocol          = "TCP"
        destination_ports = ["5432"]
      }
    }
  }

  # Management access is limited to one approved mock jump-host IP.
  # Stateful rules track replies, so broad reverse permits are not required.
  rule {
    display_name       = "jump-host-ssh"
    source_groups      = [var.admin_cidr]
    destination_groups = [for tier in ["web", "app", "db"] : nsxt_policy_group.tier[tier].path]
    action             = "ALLOW"
    logged             = true
    service_entries {
      l4_port_set_entry {
        protocol          = "TCP"
        destination_ports = ["22"]
      }
    }
  }

  # Omitted source/destination/services mean ANY, but only within policy scope.
  # This blocks new unapproved inbound, outbound and east-west flows.
  rule {
    display_name = "deny-unapproved-lab-traffic"
    action       = "DROP"
    logged       = true
  }

  lifecycle {
    create_before_destroy = true
  }
}
