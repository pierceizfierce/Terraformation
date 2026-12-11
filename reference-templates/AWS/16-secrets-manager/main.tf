# Creates secret metadata only, no version/value. Existing approved KMS key and scoped secret access/rotation required. Never put a secret in tfvars, logs or Terraform state.
resource "aws_secretsmanager_secret" "example" {
  count                   = var.enable_lab ? 1 : 0
  name                    = var.name
  description             = "Application secret container; value provisioned out of band"
  kms_key_id              = var.kms_key_id
  recovery_window_in_days = 30
  tags                    = var.tags
}
