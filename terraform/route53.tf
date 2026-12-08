# Public DNS hosted zone
resource "aws_route53_zone" "resume" {
  name    = "asherwiswell.com"
  comment = "Cloud Resume Challenge DNS"

  force_destroy = false

  lifecycle {
    prevent_destroy = true
  }
}

# ACM DNS validation records
resource "aws_route53_record" "certificate_validation" {
  for_each = {
    for dvo in aws_acm_certificate.resume.domain_validation_options :
    dvo.domain_name => {
      name   = dvo.resource_record_name
      record = dvo.resource_record_value
      type   = dvo.resource_record_type
    }
  }

  zone_id = aws_route53_zone.resume.zone_id
  name    = each.value.name
  type    = each.value.type
  ttl     = 300
  records = [each.value.record]
}

# Apex domain IPv4 and IPv6 alias records
resource "aws_route53_record" "apex" {
  for_each = toset(["A", "AAAA"])

  zone_id = aws_route53_zone.resume.zone_id
  name    = "asherwiswell.com"
  type    = each.value

  alias {
    name                   = aws_cloudfront_distribution.resume.domain_name
    zone_id                = aws_cloudfront_distribution.resume.hosted_zone_id
    evaluate_target_health = false
  }
}

# WWW subdomain IPv4 and IPv6 alias records
resource "aws_route53_record" "www" {
  for_each = toset(["A", "AAAA"])

  zone_id = aws_route53_zone.resume.zone_id
  name    = "www.asherwiswell.com"
  type    = each.value

  alias {
    name                   = aws_cloudfront_distribution.resume.domain_name
    zone_id                = aws_cloudfront_distribution.resume.hosted_zone_id
    evaluate_target_health = false
  }
}