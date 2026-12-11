# S3 explicit safety controls; count shares the same default-off gate as bucket.
resource "aws_s3_bucket_public_access_block" "guard" {
  count                   = var.enable_lab ? 1 : 0
  bucket                  = aws_s3_bucket.example[0].id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
resource "aws_s3_bucket_ownership_controls" "guard" {
  count  = var.enable_lab ? 1 : 0
  bucket = aws_s3_bucket.example[0].id
  rule { object_ownership = "BucketOwnerEnforced" }
}
resource "aws_s3_bucket_versioning" "guard" {
  count  = var.enable_lab ? 1 : 0
  bucket = aws_s3_bucket.example[0].id
  versioning_configuration { status = "Enabled" }
}
resource "aws_s3_bucket_server_side_encryption_configuration" "guard" {
  count  = var.enable_lab ? 1 : 0
  bucket = aws_s3_bucket.example[0].id
  rule {
    apply_server_side_encryption_by_default { sse_algorithm = "AES256" }
  }
}
