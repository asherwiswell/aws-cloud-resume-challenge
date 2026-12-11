
# Generate Lambda deployment package from local source code
data "archive_file" "lambda_package" {
  type        = "zip"
  source_file = "${path.module}/../backend/lambda_function.py"
  output_path = "${path.module}/build/lambda_function.zip"
}


# Visitor counter Lambda function
resource "aws_lambda_function" "visitor_counter" {
  function_name = "cloud-resume-visitor-counter"
  description   = ""
  role          = aws_iam_role.lambda_execution.arn
  handler       = "lambda_function.lambda_handler"
  runtime       = "python3.13"
  package_type  = "Zip"

  filename         = data.archive_file.lambda_package.output_path
  source_code_hash = data.archive_file.lambda_package.output_base64sha256

  architectures = ["x86_64"]
  memory_size   = 128
  timeout       = 10
  publish       = false

  reserved_concurrent_executions = -1

  ephemeral_storage {
    size = 512
  }

  environment {
    variables = {
      TABLE_NAME = aws_dynamodb_table.visitor_counter.name
      COUNTER_ID = "resume"
    }
  }

  tracing_config {
    mode = "PassThrough"
  }

  logging_config {
    log_format = "Text"
    log_group  = aws_cloudwatch_log_group.visitor_counter.name
  }

  lifecycle {
    ignore_changes = [
      filename,
      source_code_hash
    ]
  }
}
