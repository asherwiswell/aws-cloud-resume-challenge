
# Lambda execution role
resource "aws_iam_role" "lambda_execution" {
  name                 = "CloudResumeLambdaRole"
  path                 = "/"
  description          = "Execution role for the Cloud Resume visitor counter Lambda function"
  max_session_duration = 3600

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Principal = {
          Service = "lambda.amazonaws.com"
        }

        Action = "sts:AssumeRole"
      }
    ]
  })
}

# Least-privilege DynamoDB permissions policy
resource "aws_iam_policy" "dynamodb_access" {
  name        = "CloudResumeDynamoDBPolicy"
  path        = "/"
  description = "Allows Lambda to update the Cloud Resume visitor counter table"

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Sid      = "UpdateVisitorCounter"
        Effect   = "Allow"
        Action   = "dynamodb:UpdateItem"
        Resource = aws_dynamodb_table.visitor_counter.arn
      }
    ]
  })
}

# Attach custom DynamoDB policy to Lambda role
resource "aws_iam_role_policy_attachment" "dynamodb_access" {
  role       = aws_iam_role.lambda_execution.name
  policy_arn = aws_iam_policy.dynamodb_access.arn
}

# Attach AWS-managed CloudWatch logging policy
resource "aws_iam_role_policy_attachment" "lambda_logging" {
  role       = aws_iam_role.lambda_execution.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}
