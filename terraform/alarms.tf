resource "aws_cloudwatch_metric_alarm" "lambda_errors" {
  alarm_name          = "cloud-resume-lambda-errors"
  alarm_description   = "Detects failed executions of the visitor counter Lambda function"
  namespace           = "AWS/Lambda"
  metric_name         = "Errors"
  statistic           = "Sum"
  period              = 300
  evaluation_periods  = 1
  datapoints_to_alarm = 1
  threshold           = 1
  comparison_operator = "GreaterThanOrEqualToThreshold"
  treat_missing_data  = "notBreaching"
  actions_enabled     = true

  dimensions = {
    FunctionName = aws_lambda_function.visitor_counter.function_name
  }

  alarm_actions = [
    aws_sns_topic.monitoring.arn
  ]

  ok_actions = [
    aws_sns_topic.monitoring.arn
  ]

  tags = {
    Name        = "CloudResumeLambdaErrors"
    Project     = "CloudResumeChallenge"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

resource "aws_cloudwatch_metric_alarm" "lambda_throttles" {
  alarm_name          = "cloud-resume-lambda-throttles"
  alarm_description   = "Detects throttled invocations of the visitor counter Lambda function"
  namespace           = "AWS/Lambda"
  metric_name         = "Throttles"
  statistic           = "Sum"
  period              = 300
  evaluation_periods  = 1
  datapoints_to_alarm = 1
  threshold           = 1
  comparison_operator = "GreaterThanOrEqualToThreshold"
  treat_missing_data  = "notBreaching"
  actions_enabled     = true

  dimensions = {
    FunctionName = aws_lambda_function.visitor_counter.function_name
  }

  alarm_actions = [
    aws_sns_topic.monitoring.arn
  ]

  ok_actions = [
    aws_sns_topic.monitoring.arn
  ]

  tags = {
    Name        = "CloudResumeLambdaThrottles"
    Project     = "CloudResumeChallenge"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

resource "aws_cloudwatch_metric_alarm" "lambda_duration" {
  alarm_name          = "cloud-resume-lambda-duration"
  alarm_description   = "Detects slow executions of the visitor counter Lambda function"
  namespace           = "AWS/Lambda"
  metric_name         = "Duration"
  statistic           = "Maximum"
  period              = 300
  evaluation_periods  = 1
  datapoints_to_alarm = 1
  threshold           = 3000
  comparison_operator = "GreaterThanOrEqualToThreshold"
  treat_missing_data  = "notBreaching"
  actions_enabled     = true

  dimensions = {
    FunctionName = aws_lambda_function.visitor_counter.function_name
  }

  alarm_actions = [
    aws_sns_topic.monitoring.arn
  ]

  ok_actions = [
    aws_sns_topic.monitoring.arn
  ]

  tags = {
    Name        = "CloudResumeLambdaDuration"
    Project     = "CloudResumeChallenge"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

resource "aws_cloudwatch_metric_alarm" "api_gateway_errors" {
  alarm_name          = "cloud-resume-api-gateway-5xx"
  alarm_description   = "Detects server-side HTTP errors from the Cloud Resume API"
  namespace           = "AWS/ApiGateway"
  metric_name         = "5xx"
  statistic           = "Sum"
  period              = 300
  evaluation_periods  = 1
  datapoints_to_alarm = 1
  threshold           = 1
  comparison_operator = "GreaterThanOrEqualToThreshold"
  treat_missing_data  = "notBreaching"
  actions_enabled     = true

  dimensions = {
    ApiId = aws_apigatewayv2_api.resume.id
  }

  alarm_actions = [
    aws_sns_topic.monitoring.arn
  ]

  ok_actions = [
    aws_sns_topic.monitoring.arn
  ]

  tags = {
    Name        = "CloudResumeAPIGatewayErrors"
    Project     = "CloudResumeChallenge"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

resource "aws_cloudwatch_metric_alarm" "api_gateway_latency" {
  alarm_name          = "cloud-resume-api-gateway-latency"
  alarm_description   = "Detects slow responses from the Cloud Resume API"
  namespace           = "AWS/ApiGateway"
  metric_name         = "Latency"
  statistic           = "Maximum"
  period              = 300
  evaluation_periods  = 1
  datapoints_to_alarm = 1
  threshold           = 5000
  comparison_operator = "GreaterThanOrEqualToThreshold"
  treat_missing_data  = "notBreaching"
  actions_enabled     = true

  dimensions = {
    ApiId = aws_apigatewayv2_api.resume.id
  }

  alarm_actions = [
    aws_sns_topic.monitoring.arn
  ]

  ok_actions = [
    aws_sns_topic.monitoring.arn
  ]

  tags = {
    Name        = "CloudResumeAPIGatewayLatency"
    Project     = "CloudResumeChallenge"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

resource "aws_cloudwatch_metric_alarm" "dynamodb_write_throttles" {
  alarm_name          = "cloud-resume-dynamodb-write-throttles"
  alarm_description   = "Detects throttled write operations on the visitor counter table"
  namespace           = "AWS/DynamoDB"
  metric_name         = "WriteThrottleEvents"
  statistic           = "Sum"
  period              = 300
  evaluation_periods  = 1
  datapoints_to_alarm = 1
  threshold           = 1
  comparison_operator = "GreaterThanOrEqualToThreshold"
  treat_missing_data  = "notBreaching"
  actions_enabled     = true

  dimensions = {
    TableName = aws_dynamodb_table.visitor_counter.name
  }

  alarm_actions = [
    aws_sns_topic.monitoring.arn
  ]

  ok_actions = [
    aws_sns_topic.monitoring.arn
  ]

  tags = {
    Name        = "CloudResumeDynamoDBWriteThrottles"
    Project     = "CloudResumeChallenge"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

resource "aws_cloudwatch_metric_alarm" "dynamodb_system_errors" {
  alarm_name          = "cloud-resume-dynamodb-system-errors"
  alarm_description   = "Detects DynamoDB system errors during visitor counter updates"
  namespace           = "AWS/DynamoDB"
  metric_name         = "SystemErrors"
  statistic           = "Sum"
  period              = 300
  evaluation_periods  = 1
  datapoints_to_alarm = 1
  threshold           = 1
  comparison_operator = "GreaterThanOrEqualToThreshold"
  treat_missing_data  = "notBreaching"
  actions_enabled     = true

  dimensions = {
    TableName = aws_dynamodb_table.visitor_counter.name
    Operation = "UpdateItem"
  }

  alarm_actions = [
    aws_sns_topic.monitoring.arn
  ]

  ok_actions = [
    aws_sns_topic.monitoring.arn
  ]

  tags = {
    Name        = "CloudResumeDynamoDBSystemErrors"
    Project     = "CloudResumeChallenge"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}