# Globally unique synthetic bucket name. Companion guardrails explicitly block public access, enforce bucket-owner ownership, enable versioning and encryption. Grant scoped IAM; review retention, cost and lifecycle.
resource "aws_s3_bucket" "example" {
  count         = var.enable_lab ? 1 : 0
  bucket        = var.name
  force_destroy = false
  tags          = var.tags
}
