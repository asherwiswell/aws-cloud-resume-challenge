# Amazon CloudFront

[Back to Terraform overview](../11-terraform.md)

## Implementation

- Discovered the existing CloudFront distribution configuration.
- Configured Origin Access Control.
- Preserved the private S3 origin.
- Preserved HTTPS redirection and cache behavior.
- Preserved the ACM certificate association.
- Preserved the existing WAF association.
- Resolved an origin configuration discrepancy.
- Imported the CloudFront distribution and Origin Access Control.
- Verified website functionality.
- Confirmed infrastructure consistency.

## Implementation Screenshots

- [Cloudfront distribution config](../../screenshots/terraform/cloudfront/terraform-cloudfront-distribution-config.png)
- [Cloudfront final no changes](../../screenshots/terraform/cloudfront/terraform-cloudfront-final-no-changes.png)
- [Cloudfront import blocks](../../screenshots/terraform/cloudfront/terraform-cloudfront-import-blocks.png)
- [Cloudfront import plan](../../screenshots/terraform/cloudfront/terraform-cloudfront-import-plan.png)
- [Cloudfront import success](../../screenshots/terraform/cloudfront/terraform-cloudfront-import-success.png)
- [Cloudfront no changes](../../screenshots/terraform/cloudfront/terraform-cloudfront-no-changes.png)
- [Cloudfront oac config](../../screenshots/terraform/cloudfront/terraform-cloudfront-oac-config.png)

---

[Back to Terraform overview](../11-terraform.md)

[Back to project overview](../../README.md)
