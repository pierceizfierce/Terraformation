# Role trust only, no permissions. Use dedicated scoped policies and an instance profile separately; restrict iam:PassRole to this exact role. Never attach AdministratorAccess.
resource "aws_iam_role" "example" {
  count = var.enable_lab ? 1 : 0
  name  = var.name
  # Trust only EC2; this attaches no permission policy or instance profile.
  assume_role_policy    = jsonencode({ Version = "2012-10-17", Statement = [{ Effect = "Allow", Principal = { Service = "ec2.amazonaws.com" }, Action = "sts:AssumeRole" }] })
  max_session_duration  = 3600
  force_detach_policies = false
  tags                  = var.tags
}
