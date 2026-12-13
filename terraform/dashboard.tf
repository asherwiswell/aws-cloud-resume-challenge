resource "aws_cloudwatch_dashboard" "monitoring" {
  dashboard_name = "cloud-resume-monitoring"

  dashboard_body = jsonencode({
    start          = "-PT3H"
    periodOverride = "inherit"

    widgets = [
      {
        type   = "alarm"
        x      = 0
        y      = 0
        width  = 24
        height = 4

        properties = {
          title = "Cloud Resume - Application Alarm Status"

          alarms = [
            aws_cloudwatch_metric_alarm.lambda_errors.arn,
            aws_cloudwatch_metric_alarm.lambda_throttles.arn,
            aws_cloudwatch_metric_alarm.lambda_duration.arn,
            aws_cloudwatch_metric_alarm.api_gateway_errors.arn,
            aws_cloudwatch_metric_alarm.api_gateway_latency.arn,
            aws_cloudwatch_metric_alarm.dynamodb_write_throttles.arn,
            aws_cloudwatch_metric_alarm.dynamodb_system_errors.arn
          ]
        }
      },
      {
        type   = "metric"
        x      = 0
        y      = 4
        width  = 8
        height = 6

        properties = {
          title   = "Lambda Invocations"
          region  = var.aws_region
          view    = "timeSeries"
          stacked = false
          period  = 300
          stat    = "Sum"

          metrics = [
            ["AWS/Lambda", "Invocations", "FunctionName", aws_lambda_function.visitor_counter.function_name]
          ]
        }
      },
      {
        type   = "metric"
        x      = 8
        y      = 4
        width  = 8
        height = 6

        properties = {
          title   = "Lambda Errors and Throttles"
          region  = var.aws_region
          view    = "timeSeries"
          stacked = false
          period  = 300
          stat    = "Sum"

          metrics = [
            ["AWS/Lambda", "Errors", "FunctionName", aws_lambda_function.visitor_counter.function_name],
            ["AWS/Lambda", "Throttles", "FunctionName", aws_lambda_function.visitor_counter.function_name]
          ]
        }
      },
      {
        type   = "metric"
        x      = 16
        y      = 4
        width  = 8
        height = 6

        properties = {
          title   = "Lambda Duration (ms)"
          region  = var.aws_region
          view    = "timeSeries"
          stacked = false
          period  = 300

          metrics = [
            ["AWS/Lambda", "Duration", "FunctionName", aws_lambda_function.visitor_counter.function_name, { stat = "Average", label = "Average Duration" }],
            ["AWS/Lambda", "Duration", "FunctionName", aws_lambda_function.visitor_counter.function_name, { stat = "Maximum", label = "Maximum Duration" }]
          ]

          annotations = {
            horizontal = [
              {
                label = "Duration Alarm Threshold"
                value = 3000
              }
            ]
          }
        }
      },
      {
        type   = "metric"
        x      = 0
        y      = 10
        width  = 8
        height = 6

        properties = {
          title   = "API Gateway Requests"
          region  = var.aws_region
          view    = "timeSeries"
          stacked = false
          period  = 300
          stat    = "Sum"

          metrics = [
            ["AWS/ApiGateway", "Count", "ApiId", aws_apigatewayv2_api.resume.id]
          ]
        }
      },
      {
        type   = "metric"
        x      = 8
        y      = 10
        width  = 8
        height = 6

        properties = {
          title   = "API Gateway Errors"
          region  = var.aws_region
          view    = "timeSeries"
          stacked = false
          period  = 300
          stat    = "Sum"

          metrics = [
            ["AWS/ApiGateway", "4xx", "ApiId", aws_apigatewayv2_api.resume.id],
            ["AWS/ApiGateway", "5xx", "ApiId", aws_apigatewayv2_api.resume.id]
          ]
        }
      },
      {
        type   = "metric"
        x      = 16
        y      = 10
        width  = 8
        height = 6

        properties = {
          title   = "API Gateway Latency (ms)"
          region  = var.aws_region
          view    = "timeSeries"
          stacked = false
          period  = 300

          metrics = [
            ["AWS/ApiGateway", "Latency", "ApiId", aws_apigatewayv2_api.resume.id, { stat = "Average", label = "Average Latency" }],
            ["AWS/ApiGateway", "Latency", "ApiId", aws_apigatewayv2_api.resume.id, { stat = "Maximum", label = "Maximum Latency" }]
          ]

          annotations = {
            horizontal = [
              {
                label = "Latency Alarm Threshold"
                value = 5000
              }
            ]
          }
        }
      },
      {
        type   = "metric"
        x      = 0
        y      = 16
        width  = 24
        height = 6

        properties = {
          title   = "DynamoDB Activity and Errors"
          region  = var.aws_region
          view    = "timeSeries"
          stacked = false
          period  = 300
          stat    = "Sum"

          metrics = [
            ["AWS/DynamoDB", "ConsumedWriteCapacityUnits", "TableName", aws_dynamodb_table.visitor_counter.name, { yAxis = "left" }],
            ["AWS/DynamoDB", "WriteThrottleEvents", "TableName", aws_dynamodb_table.visitor_counter.name, { yAxis = "right" }],
            ["AWS/DynamoDB", "SystemErrors", "TableName", aws_dynamodb_table.visitor_counter.name, "Operation", "UpdateItem", { yAxis = "right" }]
          ]

          yAxis = {
            left = {
              label = "Write Capacity Units"
              min   = 0
            }

            right = {
              label = "Errors and Throttles"
              min   = 0
            }
          }
        }
      }
    ]
  })
}