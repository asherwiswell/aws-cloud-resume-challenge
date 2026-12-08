# AWS Lambda and CloudWatch

[Back to Terraform overview](../11-terraform.md)

## Implementation

- Discovered existing Lambda function settings.
- Downloaded the existing Lambda deployment package.
- Verified deployment package SHA-256 hashes.
- Compared deployed and local Python source code.
- Configured the Terraform Archive provider.
- Preserved Lambda environment variables.
- Configured CloudWatch log retention.
- Imported Lambda and CloudWatch resources.
- Generated a Terraform-managed deployment package.
- Performed a controlled Lambda code redeployment.
- Verified application functionality and package integrity.
- Confirmed the final Terraform plan contained no changes.

## Implementation Screenshots

- [Archive provider config](../../screenshots/terraform/lambda/terraform-archive-provider-config.png)
- [Archive provider init](../../screenshots/terraform/lambda/terraform-archive-provider-init.png)
- [Cloudwatch config](../../screenshots/terraform/lambda/terraform-cloudwatch-config.png)
- [Cloudwatch verification](../../screenshots/terraform/lambda/terraform-cloudwatch-verification.png)
- [Lambda archive config](../../screenshots/terraform/lambda/terraform-lambda-archive-config.png)
- [Lambda deployment verification](../../screenshots/terraform/lambda/terraform-lambda-deployment-verification.png)
- [Lambda environment config](../../screenshots/terraform/lambda/terraform-lambda-environment-config.png)
- [Lambda final config](../../screenshots/terraform/lambda/terraform-lambda-final-config.png)
- [Lambda final functionality test](../../screenshots/terraform/lambda/terraform-lambda-final-functionality-test.png)
- [Lambda final hash verification](../../screenshots/terraform/lambda/terraform-lambda-final-hash-verification.png)
- [Lambda final no changes](../../screenshots/terraform/lambda/terraform-lambda-final-no-changes.png)
- [Lambda function config](../../screenshots/terraform/lambda/terraform-lambda-function-config.png)
- [Lambda generated hash](../../screenshots/terraform/lambda/terraform-lambda-generated-hash.png)
- [Lambda generated package](../../screenshots/terraform/lambda/terraform-lambda-generated-package.png)
- [Lambda import blocks](../../screenshots/terraform/lambda/terraform-lambda-import-blocks.png)
- [Lambda import plan](../../screenshots/terraform/lambda/terraform-lambda-import-plan.png)
- [Lambda import success](../../screenshots/terraform/lambda/terraform-lambda-import-success.png)
- [Lambda initial plan](../../screenshots/terraform/lambda/terraform-lambda-initial-plan.png)
- [Lambda lifecycle config](../../screenshots/terraform/lambda/terraform-lambda-lifecycle-config.png)
- [Lambda no changes](../../screenshots/terraform/lambda/terraform-lambda-no-changes.png)
- [Lambda package comparison](../../screenshots/terraform/lambda/terraform-lambda-package-comparison.png)
- [Lambda package download](../../screenshots/terraform/lambda/terraform-lambda-package-download.png)
- [Lambda package hash](../../screenshots/terraform/lambda/terraform-lambda-package-hash.png)
- [Lambda redeployment plan](../../screenshots/terraform/lambda/terraform-lambda-redeployment-plan.png)
- [Lambda redeployment success](../../screenshots/terraform/lambda/terraform-lambda-redeployment-success.png)
- [Lambda source integrity](../../screenshots/terraform/lambda/terraform-lambda-source-integrity.png)
- [Lambda source verification](../../screenshots/terraform/lambda/terraform-lambda-source-verification.png)
- [Lambda state list](../../screenshots/terraform/lambda/terraform-lambda-state-list.png)

---

[Back to Terraform overview](../11-terraform.md)

[Back to project overview](../../README.md)
