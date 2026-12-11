# Private registry repository; IAM auth and VPC endpoints/private DNS are separate. No force deletion; scan findings require review.
resource "aws_ecr_repository" "example" {
  count                = var.enable_lab ? 1 : 0
  name                 = var.name
  image_tag_mutability = "IMMUTABLE"
  force_delete         = false
  image_scanning_configuration { scan_on_push = true }
  encryption_configuration { encryption_type = "AES256" }
  tags = var.tags
}
