# Website URLs
output "website_url" {
  description = "Primary Cloud Resume website URL"
  value       = "https://asherwiswell.com"
}

output "website_www_url" {
  description = "Alternative Cloud Resume website URL"
  value       = "https://www.asherwiswell.com"
}

# S3
output "s3_bucket_name" {
  description = "S3 bucket hosting the resume frontend"
  value       = aws_s3_bucket.resume.bucket
}

# CloudFront
output "cloudfront_distribution_id" {
  description = "CloudFront distribution ID used for cache invalidation"
  value       = aws_cloudfront_distribution.resume.id
}

output "cloudfront_domain_name" {
  description = "CloudFront distribution domain name"
  value       = aws_cloudfront_distribution.resume.domain_name
}

# API Gateway
output "api_endpoint" {
  description = "Base URL of the HTTP API"
  value       = aws_apigatewayv2_api.resume.api_endpoint
}

output "visitor_counter_endpoint" {
  description = "Visitor counter API endpoint"
  value       = "${aws_apigatewayv2_api.resume.api_endpoint}/visitor-count"
}

# Lambda
output "lambda_function_name" {
  description = "Name of the visitor counter Lambda function"
  value       = aws_lambda_function.visitor_counter.function_name
}

# DynamoDB
output "dynamodb_table_name" {
  description = "DynamoDB visitor counter table name"
  value       = aws_dynamodb_table.visitor_counter.name
}

# Route 53
output "route53_hosted_zone_id" {
  description = "Route 53 public hosted zone ID"
  value       = aws_route53_zone.resume.zone_id
}

# CloudWatch
output "cloudwatch_log_group_name" {
  description = "CloudWatch log group for the Lambda function"
  value       = aws_cloudwatch_log_group.visitor_counter.name
}

output "github_frontend_role_arn" {
  description = "IAM role ARN for GitHub Actions frontend deployment"
  value       = aws_iam_role.github_frontend.arn
}

output "github_backend_role_arn" {
  description = "IAM role ARN for GitHub Actions backend deployment"
  value       = aws_iam_role.github_backend.arn
}

output "monitoring_sns_topic_arn" {
  description = "ARN of the SNS topic used for monitoring alerts"
  value       = aws_sns_topic.monitoring.arn
}

output "cloudwatch_dashboard_name" {
  description = "Name of the Cloud Resume monitoring dashboard"
  value       = aws_cloudwatch_dashboard.monitoring.dashboard_name
}

output "cloudwatch_dashboard_url" {
  description = "AWS Console URL for the monitoring dashboard"
  value       = "https://${var.aws_region}.console.aws.amazon.com/cloudwatch/home?region=${var.aws_region}#dashboards:name=${aws_cloudwatch_dashboard.monitoring.dashboard_name}"
}