# Phase 11 - Terraform Infrastructure as Code

[Back to project overview](../README.md)

## Overview

This phase transitioned the existing manually provisioned AWS infrastructure into Terraform-managed Infrastructure as Code (IaC).

Rather than destroying and recreating existing resources, an incremental infrastructure adoption strategy was implemented using Terraform import blocks, configuration reconciliation, dependency management, and controlled execution plans.

## Implementation Results

| Metric | Result |
|---|---|
| Terraform-managed resources | 28 |
| Terraform data sources | 2 |
| Terraform outputs | 11 |
| Final configuration validation | Successful |
| Final infrastructure plan | No changes |
| Existing resources destroyed during migration | 0 |
| Website functionality | Verified |

## Managed Infrastructure

| Service | Managed Resources |
|---|---:|
| Amazon DynamoDB | 1 |
| Amazon S3 | 6 |
| AWS IAM | 4 |
| AWS Lambda | 1 |
| Amazon CloudWatch | 1 |
| Amazon API Gateway | 5 |
| AWS Certificate Manager | 1 |
| Amazon Route 53 | 7 |
| Amazon CloudFront | 2 |
| **Total** | **28** |

## Infrastructure Adoption Strategy

The following workflow was used to safely adopt existing infrastructure:

1. Discover existing resource configurations using the AWS CLI.
2. Create Terraform configurations matching deployed resources.
3. Define Terraform import blocks.
4. Format and validate Terraform configurations.
5. Generate and review execution plans.
6. Resolve configuration discrepancies before applying changes.
7. Save and apply verified import plans.
8. Verify imported resources in Terraform state.
9. Confirm infrastructure consistency using subsequent Terraform plans.
10. Verify application functionality following infrastructure adoption.

Intentional infrastructure modifications were reviewed and applied separately from resource imports.

## Terraform Configuration

Terraform configuration files are organized by AWS service to improve readability and maintainability.

- [Provider requirements](../terraform/versions.tf)
- [Provider configuration](../terraform/providers.tf)
- [Input variables](../terraform/variables.tf)
- [DynamoDB](../terraform/dynamodb.tf)
- [Amazon S3](../terraform/s3.tf)
- [AWS IAM](../terraform/iam.tf)
- [AWS Lambda](../terraform/lambda.tf)
- [CloudWatch](../terraform/cloudwatch.tf)
- [API Gateway](../terraform/api_gateway.tf)
- [ACM](../terraform/acm.tf)
- [Route 53](../terraform/route53.tf)
- [CloudFront](../terraform/cloudfront.tf)
- [Resource import blocks](../terraform/imports.tf)
- [Terraform outputs](../terraform/outputs.tf)

## Implementation Documentation

| Section | Documentation |
|---|---|
| Environment setup | [Terraform environment setup](terraform/01-environment-setup.md) |
| DynamoDB | [Database infrastructure](terraform/02-dynamodb.md) |
| Amazon S3 | [Storage and security configuration](terraform/03-s3.md) |
| AWS IAM | [Identity and access management](terraform/04-iam.md) |
| Lambda and CloudWatch | [Serverless computing and logging](terraform/05-lambda-cloudwatch.md) |
| API Gateway | [HTTP API infrastructure](terraform/06-api-gateway.md) |
| ACM and Route 53 | [Certificate and DNS management](terraform/07-acm-route53.md) |
| CloudFront | [Content delivery and origin security](terraform/08-cloudfront.md) |
| Final validation | [Infrastructure validation and outputs](terraform/09-final-validation.md) |

## Troubleshooting Highlights

### Terraform Configuration Reconciliation

Existing AWS resource configurations were compared against Terraform configurations to identify discrepancies before importing resources.

Computed attributes, provider defaults, and resource-specific configuration differences were evaluated to prevent unintended infrastructure changes.

### Lambda Deployment Package Integrity

The existing Lambda deployment package was downloaded and inspected. SHA-256 hashes and source code comparisons were used to verify application integrity.

The Terraform Archive provider was subsequently configured to generate deployment packages from the local Python source code.

A controlled Lambda code redeployment was performed and verified.

### API Gateway CORS Configuration

End-to-end testing identified a CORS configuration issue affecting the www subdomain.

The Terraform configuration was updated to permit both custom website origins. The change was reviewed, applied, and verified through browser testing.

### CloudFront Origin Configuration

An initial CloudFront import plan identified an unintended origin configuration change.

The Terraform configuration was reconciled with the existing Origin Access Control configuration, resulting in an import-only execution plan with no infrastructure modifications.

### Resource Dependency Management

Hardcoded infrastructure identifiers were replaced with Terraform resource references where appropriate.

This established implicit dependencies between CloudFront, Amazon S3 bucket policies, Route 53 DNS records, IAM policies, Lambda functions, and other supporting resources.

## Security and State Management

- Temporary MFA-authenticated AWS credentials used during infrastructure adoption.
- AWS credentials excluded from application and Terraform source code.
- Terraform state files excluded from Git version control.
- Saved Terraform execution plans excluded from Git version control.
- Generated Lambda deployment packages excluded from Git version control.
- Terraform provider dependency lock file retained for reproducibility.
- Lifecycle destruction protection configured for selected critical resources.
- Existing IAM least-privilege policies and resource-based access controls preserved.

## Infrastructure Management Scope

Terraform currently uses local state for infrastructure management.

The CloudFront pricing subscription, associated WAF configuration, external domain registration, frontend website objects, and live DynamoDB counter data remain outside the current Terraform management scope.

CloudFront's existing WAF association is preserved in the Terraform distribution configuration.

Remote state management and automated infrastructure workflows may be evaluated during future project phases.

## Final Validation

The completed Terraform configuration was formatted, validated, and compared against deployed AWS infrastructure.

The final execution plan confirmed that the managed infrastructure matched the Terraform configuration.

![Final Terraform Validation](../screenshots/terraform/validation/terraform-final-no-changes.png)

Additional verification:

- [Managed resource count](../screenshots/terraform/validation/terraform-final-resource-count.png)
- [Terraform output values](../screenshots/terraform/validation/terraform-outputs-verification.png)

## Skills Demonstrated

- Infrastructure as Code using HashiCorp Terraform
- Existing infrastructure discovery using AWS CLI
- Terraform resource imports
- Terraform state management
- Declarative infrastructure configuration
- Provider configuration and dependency management
- Infrastructure drift detection
- Execution plan analysis
- Controlled infrastructure modifications
- Implicit resource dependency management
- Lambda deployment package generation
- SHA-256 integrity verification
- Cloud infrastructure troubleshooting
- Secure infrastructure management
- Infrastructure validation and documentation

---

[Back to project overview](../README.md)