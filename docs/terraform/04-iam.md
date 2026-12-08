# AWS Identity and Access Management

[Back to Terraform overview](../11-terraform.md)

## Implementation

- Discovered existing IAM role and policy configurations.
- Configured the Lambda execution role.
- Preserved the Lambda service trust relationship.
- Preserved least-privilege DynamoDB permissions.
- Configured IAM policy attachments.
- Imported four IAM resources.
- Verified infrastructure consistency.

## Implementation Screenshots

- [Iam attachments config](../../screenshots/terraform/iam/terraform-iam-attachments-config.png)
- [Iam import blocks](../../screenshots/terraform/iam/terraform-iam-import-blocks.png)
- [Iam import plan](../../screenshots/terraform/iam/terraform-iam-import-plan.png)
- [Iam import success](../../screenshots/terraform/iam/terraform-iam-import-success.png)
- [Iam no changes](../../screenshots/terraform/iam/terraform-iam-no-changes.png)
- [Iam role config](../../screenshots/terraform/iam/terraform-iam-role-config.png)
- [Iam state list](../../screenshots/terraform/iam/terraform-iam-state-list.png)

---

[Back to Terraform overview](../11-terraform.md)

[Back to project overview](../../README.md)
