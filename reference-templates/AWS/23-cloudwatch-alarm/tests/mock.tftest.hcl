mock_provider "aws" {}
run "disabled_by_default" {
  command = plan
  assert {
    condition     = length(aws_cloudwatch_metric_alarm.example) == 0
    error_message = "Default must not create resources."
  }
}
run "approved_mock_plan" {
  command = plan
  variables { enable_lab = true }
  assert {
    condition     = length(aws_cloudwatch_metric_alarm.example) == 1
    error_message = "Expected exactly one resource in mock plan."
  }
}
