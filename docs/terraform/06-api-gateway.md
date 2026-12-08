# Amazon API Gateway

[Back to Terraform overview](../11-terraform.md)

## Implementation

- Discovered the existing HTTP API configuration.
- Configured the Lambda proxy integration.
- Configured the POST visitor counter route.
- Preserved automatic stage deployment.
- Preserved API throttling settings.
- Configured Lambda invocation permissions.
- Imported five API-related resources.
- Verified API functionality and CORS response headers.
- Identified a CORS issue affecting the www subdomain.
- Updated CORS configuration through Terraform.
- Verified visitor counter functionality on both domains.

## Implementation Screenshots

- [Api browser verification](../../screenshots/terraform/api-gateway/terraform-api-browser-verification.png)
- [Api cloudwatch verification](../../screenshots/terraform/api-gateway/terraform-api-cloudwatch-verification.png)
- [Api cors restriction test](../../screenshots/terraform/api-gateway/terraform-api-cors-restriction-test.png)
- [Api cors test](../../screenshots/terraform/api-gateway/terraform-api-cors-test.png)
- [Api endpoint test](../../screenshots/terraform/api-gateway/terraform-api-endpoint-test.png)
- [Api gateway config](../../screenshots/terraform/api-gateway/terraform-api-gateway-config.png)
- [Api import blocks](../../screenshots/terraform/api-gateway/terraform-api-import-blocks.png)
- [Api import plan](../../screenshots/terraform/api-gateway/terraform-api-import-plan.png)
- [Api import success](../../screenshots/terraform/api-gateway/terraform-api-import-success.png)
- [Api integration config](../../screenshots/terraform/api-gateway/terraform-api-integration-config.png)
- [Api lambda permission config](../../screenshots/terraform/api-gateway/terraform-api-lambda-permission-config.png)
- [Api no changes](../../screenshots/terraform/api-gateway/terraform-api-no-changes.png)
- [Api route config](../../screenshots/terraform/api-gateway/terraform-api-route-config.png)
- [Api stage config](../../screenshots/terraform/api-gateway/terraform-api-stage-config.png)
- [Api stage verification](../../screenshots/terraform/api-gateway/terraform-api-stage-verification.png)
- [Api state list](../../screenshots/terraform/api-gateway/terraform-api-state-list.png)

---

[Back to Terraform overview](../11-terraform.md)

[Back to project overview](../../README.md)
