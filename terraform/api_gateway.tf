# HTTP API for the Cloud Resume visitor counter
resource "aws_apigatewayv2_api" "resume" {
  name                         = "cloud-resume-api"
  protocol_type                = "HTTP"
  ip_address_type              = "ipv4"
  disable_execute_api_endpoint = false
  route_selection_expression   = "$request.method $request.path"

  cors_configuration {
    allow_credentials = false
    allow_headers     = ["content-type"]
    allow_methods     = ["POST", "OPTIONS"]
    allow_origins     = ["https://asherwiswell.com", "https://www.asherwiswell.com"]
    max_age           = 300
  }
}

# API Gateway integration with the visitor counter Lambda
resource "aws_apigatewayv2_integration" "visitor_counter" {
  api_id                 = aws_apigatewayv2_api.resume.id
  integration_type       = "AWS_PROXY"
  integration_method     = "POST"
  integration_uri        = aws_lambda_function.visitor_counter.arn
  connection_type        = "INTERNET"
  payload_format_version = "2.0"
  timeout_milliseconds   = 30000
}

# Public POST route for the visitor counter
resource "aws_apigatewayv2_route" "visitor_counter" {
  api_id             = aws_apigatewayv2_api.resume.id
  route_key          = "POST /visitor-count"
  authorization_type = "NONE"
  api_key_required   = false

  target = "integrations/${aws_apigatewayv2_integration.visitor_counter.id}"
}

# Default API stage with automatic deployment and throttling
resource "aws_apigatewayv2_stage" "default" {
  api_id      = aws_apigatewayv2_api.resume.id
  name        = "$default"
  auto_deploy = true

  default_route_settings {
    detailed_metrics_enabled = false
    throttling_burst_limit   = 10
    throttling_rate_limit    = 5
  }
}

# Allow API Gateway to invoke the visitor counter Lambda
resource "aws_lambda_permission" "api_gateway" {
  statement_id  = "cd38edc3-81d8-5043-ba6e-5a726eed60d4"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.visitor_counter.function_name
  principal     = "apigateway.amazonaws.com"

  source_arn = "${aws_apigatewayv2_api.resume.execution_arn}/*/*/visitor-count"
}