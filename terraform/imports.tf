
# DynamoDB visitor counter
import {
  to = aws_dynamodb_table.visitor_counter
  id = "cloud-resume-visitor-counter"
}

# S3 resume bucket
import {
  to = aws_s3_bucket.resume
  id = "asher-wiswell-cloud-resume"
}

# S3 Block Public Access
import {
  to = aws_s3_bucket_public_access_block.resume
  id = "asher-wiswell-cloud-resume"
}

# S3 versioning
import {
  to = aws_s3_bucket_versioning.resume
  id = "asher-wiswell-cloud-resume"
}

# S3 server-side encryption
import {
  to = aws_s3_bucket_server_side_encryption_configuration.resume
  id = "asher-wiswell-cloud-resume"
}

# S3 object ownership
import {
  to = aws_s3_bucket_ownership_controls.resume
  id = "asher-wiswell-cloud-resume"
}

# S3 bucket policy
import {
  to = aws_s3_bucket_policy.resume
  id = "asher-wiswell-cloud-resume"
}

# Lambda execution role
import {
  to = aws_iam_role.lambda_execution
  id = "CloudResumeLambdaRole"
}

# Custom DynamoDB permissions policy
import {
  to = aws_iam_policy.dynamodb_access
  id = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:policy/CloudResumeDynamoDBPolicy"
}

# Attach custom DynamoDB policy
import {
  to = aws_iam_role_policy_attachment.dynamodb_access
  id = "CloudResumeLambdaRole/arn:aws:iam::${data.aws_caller_identity.current.account_id}:policy/CloudResumeDynamoDBPolicy"
}

# Attach AWS-managed Lambda logging policy
import {
  to = aws_iam_role_policy_attachment.lambda_logging
  id = "CloudResumeLambdaRole/arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

# Visitor counter Lambda function
import {
  to = aws_lambda_function.visitor_counter
  id = "cloud-resume-visitor-counter"
}

# Lambda CloudWatch log group
import {
  to = aws_cloudwatch_log_group.visitor_counter
  id = "/aws/lambda/cloud-resume-visitor-counter"
}

# Cloud Resume HTTP API
import {
  to = aws_apigatewayv2_api.resume
  id = "eonka888x0"
}

# Lambda integration
import {
  to = aws_apigatewayv2_integration.visitor_counter
  id = "eonka888x0/n8379yi"
}

# Visitor counter API route
import {
  to = aws_apigatewayv2_route.visitor_counter
  id = "eonka888x0/pihv2kb"
}

# Default API stage
import {
  to = aws_apigatewayv2_stage.default
  id = "eonka888x0/$default"
}

# API Gateway Lambda invocation permission
import {
  to = aws_lambda_permission.api_gateway
  id = "cloud-resume-visitor-counter/cd38edc3-81d8-5043-ba6e-5a726eed60d4"
}

# Import ACM certificate
import {
  to = aws_acm_certificate.resume
  id = "arn:aws:acm:us-east-1:${data.aws_caller_identity.current.account_id}:certificate/56f97d93-513a-47fa-94f5-d37df80df15f"
}

# Import Route 53 hosted zone
import {
  to = aws_route53_zone.resume
  id = "Z00133033NL0VFX9WJBL5"
}

# Import apex certificate validation record
import {
  to = aws_route53_record.certificate_validation["asherwiswell.com"]
  id = "Z00133033NL0VFX9WJBL5__a304dfcac0fbd4e05a48e5eca0caa693.asherwiswell.com_CNAME"
}

# Import WWW certificate validation record
import {
  to = aws_route53_record.certificate_validation["www.asherwiswell.com"]
  id = "Z00133033NL0VFX9WJBL5__4da4f08cfe9f47e93030716ab250dcde.www.asherwiswell.com_CNAME"
}

# Import apex IPv4 alias
import {
  to = aws_route53_record.apex["A"]
  id = "Z00133033NL0VFX9WJBL5_asherwiswell.com_A"
}

# Import apex IPv6 alias
import {
  to = aws_route53_record.apex["AAAA"]
  id = "Z00133033NL0VFX9WJBL5_asherwiswell.com_AAAA"
}

# Import WWW IPv4 alias
import {
  to = aws_route53_record.www["A"]
  id = "Z00133033NL0VFX9WJBL5_www.asherwiswell.com_A"
}

# Import WWW IPv6 alias
import {
  to = aws_route53_record.www["AAAA"]
  id = "Z00133033NL0VFX9WJBL5_www.asherwiswell.com_AAAA"
}

# Import CloudFront Origin Access Control
import {
  to = aws_cloudfront_origin_access_control.resume
  id = "E1UY2US1AICDU9"
}

# Import CloudFront distribution
import {
  to = aws_cloudfront_distribution.resume
  id = "EX89EC64KBMBC"
}