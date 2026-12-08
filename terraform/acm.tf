# TLS certificate for the Cloud Resume website
resource "aws_acm_certificate" "resume" {
  domain_name = "asherwiswell.com"

  subject_alternative_names = [
    "www.asherwiswell.com"
  ]

  validation_method = "DNS"
  key_algorithm     = "RSA_2048"

  options {
    certificate_transparency_logging_preference = "ENABLED"
    export                                      = "DISABLED"
  }

  lifecycle {
    prevent_destroy = true
  }
}