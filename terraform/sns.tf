resource "aws_sns_topic" "monitoring" {
  name         = "cloud-resume-monitoring-alerts"
  display_name = "Cloud Resume Alerts"

  tags = {
    Name        = "CloudResumeMonitoringAlerts"
    Project     = "CloudResumeChallenge"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

resource "aws_sns_topic_subscription" "monitoring_email" {
  topic_arn = aws_sns_topic.monitoring.arn
  protocol  = "email"
  endpoint  = var.monitoring_email
}