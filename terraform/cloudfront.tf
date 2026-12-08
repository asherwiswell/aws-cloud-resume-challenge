# Origin Access Control for private S3 content
resource "aws_cloudfront_origin_access_control" "resume" {
  name                              = "oac-asher-wiswell-cloud-resume.s3.us-east-1.amazonaw-mx11zu5kqpb"
  description                       = "Created by CloudFront"
  origin_access_control_origin_type = "s3"
  signing_behavior                  = "always"
  signing_protocol                  = "sigv4"
}

# CloudFront distribution
resource "aws_cloudfront_distribution" "resume" {
  enabled             = true
  is_ipv6_enabled     = true
  default_root_object = "index.html"
  comment             = ""
  price_class         = "PriceClass_All"
  http_version        = "http2"
  staging             = false

  aliases = [
    "asherwiswell.com",
    "www.asherwiswell.com"
  ]

  # Preserve the existing AWS-managed WAF association
  web_acl_id = "arn:aws:wafv2:us-east-1:${data.aws_caller_identity.current.account_id}:global/webacl/CreatedByCloudFront-35d8229e/5b19f30c-1f61-47cf-a20d-ba9df66bc374"

  origin {
    domain_name              = aws_s3_bucket.resume.bucket_regional_domain_name
    origin_id                = "asher-wiswell-cloud-resume.s3.us-east-1.amazonaws.com-mx11r848ya8"
    origin_access_control_id = aws_cloudfront_origin_access_control.resume.id

    connection_attempts = 3
    connection_timeout  = 10


  }

  default_cache_behavior {
    target_origin_id = "asher-wiswell-cloud-resume.s3.us-east-1.amazonaws.com-mx11r848ya8"

    allowed_methods = ["GET", "HEAD"]
    cached_methods  = ["GET", "HEAD"]

    viewer_protocol_policy = "redirect-to-https"
    compress               = true
    cache_policy_id        = "658327ea-f89d-4fab-a63d-7e88639e58f6"
    smooth_streaming       = false
  }

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  viewer_certificate {
    acm_certificate_arn            = aws_acm_certificate.resume.arn
    cloudfront_default_certificate = false
    ssl_support_method             = "sni-only"
    minimum_protocol_version       = "TLSv1.2_2021"
  }

  tags = {
    Name = "cloud-resume-distribution"
  }

  lifecycle {
    prevent_destroy = true
  }
}