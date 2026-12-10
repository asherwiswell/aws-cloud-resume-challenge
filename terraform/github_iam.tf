# GitHub Actions OIDC trust policy
locals {
  github_actions_trust_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Principal = {
          Federated = aws_iam_openid_connect_provider.github.arn
        }

        Action = "sts:AssumeRoleWithWebIdentity"

        Condition = {
          StringEquals = {
            "token.actions.githubusercontent.com:aud" = "sts.amazonaws.com"
            "token.actions.githubusercontent.com:sub" = "repo:asherwiswell@13938223/aws-cloud-resume-challenge@1475996902:ref:refs/heads/main"
          }
        }
      }
    ]
  })
}

# Frontend deployment IAM role
resource "aws_iam_role" "github_frontend" {
  name                 = "CloudResumeGitHubFrontendRole"
  description          = "Allows GitHub Actions to deploy frontend files"
  assume_role_policy   = local.github_actions_trust_policy
  max_session_duration = 3600

  tags = {
    Project     = "CloudResumeChallenge"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# Frontend deployment IAM policy
resource "aws_iam_policy" "github_frontend" {
  name        = "CloudResumeGitHubFrontendPolicy"
  description = "Least-privilege permissions for frontend deployment"

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Sid    = "ListResumeBucket"
        Effect = "Allow"

        Action = [
          "s3:ListBucket"
        ]

        Resource = aws_s3_bucket.resume.arn
      },
      {
        Sid    = "UploadResumeFiles"
        Effect = "Allow"

        Action = [
          "s3:PutObject",
          "s3:GetObject"
        ]

        Resource = "${aws_s3_bucket.resume.arn}/*"
      },
      {
        Sid    = "InvalidateCloudFrontCache"
        Effect = "Allow"

        Action = [
          "cloudfront:CreateInvalidation",
          "cloudfront:GetInvalidation"
        ]

        Resource = aws_cloudfront_distribution.resume.arn
      }
    ]
  })

  tags = {
    Project     = "CloudResumeChallenge"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# Attach frontend deployment policy
resource "aws_iam_role_policy_attachment" "github_frontend" {
  role       = aws_iam_role.github_frontend.name
  policy_arn = aws_iam_policy.github_frontend.arn
}

# Backend deployment IAM role
resource "aws_iam_role" "github_backend" {
  name                 = "CloudResumeGitHubBackendRole"
  description          = "Allows GitHub Actions to deploy Lambda function code"
  assume_role_policy   = local.github_actions_trust_policy
  max_session_duration = 3600

  tags = {
    Project     = "CloudResumeChallenge"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# Backend deployment IAM policy
resource "aws_iam_policy" "github_backend" {
  name        = "CloudResumeGitHubBackendPolicy"
  description = "Least-privilege permissions for backend deployment"

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Sid    = "DeployVisitorCounter"
        Effect = "Allow"

        Action = [
          "lambda:UpdateFunctionCode",
          "lambda:GetFunction",
          "lambda:GetFunctionConfiguration"
        ]

        Resource = aws_lambda_function.visitor_counter.arn
      }
    ]
  })

  tags = {
    Project     = "CloudResumeChallenge"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

# Attach backend deployment policy
resource "aws_iam_role_policy_attachment" "github_backend" {
  role       = aws_iam_role.github_backend.name
  policy_arn = aws_iam_policy.github_backend.arn
}