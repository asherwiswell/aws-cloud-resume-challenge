resource "aws_dynamodb_table" "visitor_counter" {
  name                        = "cloud-resume-visitor-counter"
  billing_mode                = "PAY_PER_REQUEST"
  hash_key                    = "id"
  table_class                 = "STANDARD"
  deletion_protection_enabled = true
  stream_enabled              = false

  attribute {
    name = "id"
    type = "S"
  }

  point_in_time_recovery {
    enabled = false
  }

  tags = {
    Environment = var.environment
    ManagedBy   = "Manual"
    Project     = "CloudResumeChallenge"
  }

  lifecycle {
    prevent_destroy = true
  }
}
