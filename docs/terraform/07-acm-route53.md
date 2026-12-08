# AWS Certificate Manager and Route 53

[Back to Terraform overview](../11-terraform.md)

## Implementation

- Discovered the existing ACM certificate configuration.
- Preserved DNS certificate validation.
- Configured the existing Route 53 hosted zone.
- Configured certificate validation CNAME records.
- Configured IPv4 and IPv6 alias records.
- Imported eight certificate and DNS resources.
- Replaced hardcoded CloudFront alias values with resource references.
- Verified DNS resolution and HTTPS connectivity.

## Implementation Screenshots

- [Acm config](../../screenshots/terraform/dns/terraform-acm-config.png)
- [Dns import blocks](../../screenshots/terraform/dns/terraform-dns-import-blocks.png)
- [Dns import plan](../../screenshots/terraform/dns/terraform-dns-import-plan.png)
- [Dns import success](../../screenshots/terraform/dns/terraform-dns-import-success.png)
- [Dns no changes](../../screenshots/terraform/dns/terraform-dns-no-changes.png)
- [Dns verification](../../screenshots/terraform/dns/terraform-dns-verification.png)
- [Route53 config](../../screenshots/terraform/dns/terraform-route53-config.png)
- [Route53 dynamic aliases](../../screenshots/terraform/dns/terraform-route53-dynamic-aliases.png)

---

[Back to Terraform overview](../11-terraform.md)

[Back to project overview](../../README.md)
