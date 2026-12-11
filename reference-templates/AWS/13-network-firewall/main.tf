# Creates firewall endpoint only in one dedicated inspection subnet. Existing reviewed policy, multi-AZ design, symmetric route insertion, monitoring and rollback required. Protection prevents inadvertent delete or policy/subnet edits.
resource "aws_networkfirewall_firewall" "example" {
  count               = var.enable_lab ? 1 : 0
  name                = var.name
  vpc_id              = var.vpc_id
  firewall_policy_arn = var.policy_arn
  subnet_mapping { subnet_id = var.subnet_id }
  delete_protection                 = true
  firewall_policy_change_protection = true
  subnet_change_protection          = true
  tags                              = var.tags
}
