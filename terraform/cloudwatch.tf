# Lambda visitor counter log group
resource "aws_cloudwatch_log_group" "visitor_counter" {
  name              = "/aws/lambda/cloud-resume-visitor-counter"
  retention_in_days = 30
  log_group_class   = "STANDARD"

  lifecycle {
    prevent_destroy = true
  }
}