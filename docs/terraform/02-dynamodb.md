# Amazon DynamoDB

[Back to Terraform overview](../11-terraform.md)

## Implementation

- Discovered the existing DynamoDB table configuration.
- Configured on-demand billing and the partition key.
- Preserved deletion protection.
- Configured Terraform lifecycle destruction protection.
- Imported the existing DynamoDB table.
- Verified Terraform state and configuration consistency.
- Preserved existing visitor counter data.

## Implementation Screenshots

- [Dynamodb config](../../screenshots/terraform/dynamodb/terraform-dynamodb-config.png)
- [Dynamodb import block](../../screenshots/terraform/dynamodb/terraform-dynamodb-import-block.png)
- [Dynamodb import plan](../../screenshots/terraform/dynamodb/terraform-dynamodb-import-plan.png)
- [Dynamodb import success](../../screenshots/terraform/dynamodb/terraform-dynamodb-import-success.png)
- [Dynamodb no changes](../../screenshots/terraform/dynamodb/terraform-dynamodb-no-changes.png)
- [Dynamodb state](../../screenshots/terraform/dynamodb/terraform-dynamodb-state.png)

---

[Back to Terraform overview](../11-terraform.md)

[Back to project overview](../../README.md)
