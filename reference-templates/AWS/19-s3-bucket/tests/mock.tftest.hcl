mock_provider "aws" {}
run "disabled_by_default" {
  command = plan
  assert {
    condition     = length(aws_s3_bucket.example) == 0
    error_message = "Default must not create resources."
  }
}
run "approved_mock_plan" {
  command = plan
  variables { enable_lab = true }
  assert {
    condition     = length(aws_s3_bucket.example) == 1
    error_message = "Expected exactly one resource in mock plan."
  }
  assert {
    condition     = aws_s3_bucket_public_access_block.guard[0].block_public_acls && aws_s3_bucket_public_access_block.guard[0].block_public_policy && aws_s3_bucket_public_access_block.guard[0].ignore_public_acls && aws_s3_bucket_public_access_block.guard[0].restrict_public_buckets
    error_message = "All public access blocks must be true."
  }
  assert {
    condition     = aws_s3_bucket_versioning.guard[0].versioning_configuration[0].status == "Enabled"
    error_message = "Bucket versioning is required."
  }
}
