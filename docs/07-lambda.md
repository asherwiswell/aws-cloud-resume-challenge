# Phase 7 - AWS Lambda and Python

[Back to project overview](../README.md)

- Created a custom least-privilege IAM policy for DynamoDB access.
- Configured a dedicated Lambda execution role.
- Configured IAM trust relationships for the Lambda service.
- Created a serverless Lambda function using Python.
- Integrated DynamoDB using the Boto3 AWS SDK.
- Configured environment variables for application settings.
- Implemented atomic visitor counter updates.
- Implemented exception handling and application logging.
- Successfully tested Lambda function execution.
- Verified persistent visitor counter updates in DynamoDB.
- Reviewed execution logs in Amazon CloudWatch.
- Configured CloudWatch log retention to minimize storage costs.

## Deployment Screenshots

**IAM Policy**

[View screenshot: IAM Policy](../screenshots/lambda/iam-dynamodb-policy.png)

**Lambda Execution Role**

[View screenshot: Lambda Role](../screenshots/lambda/iam-lambda-role.png)

**Lambda Function**

[View screenshot: Lambda Function](../screenshots/lambda/lambda-function.png)

**Environment Variables**

[View screenshot: Environment Variables](../screenshots/lambda/lambda-environment-variables.png)

**Successful Lambda Test**

[View screenshot: Lambda Test](../screenshots/lambda/lambda-test-success.png)

**Updated DynamoDB Counter**

[View screenshot: Updated Counter](../screenshots/lambda/dynamodb-updated-counter.png)

**CloudWatch Logs**

[View screenshot: CloudWatch Logs](../screenshots/lambda/lambda-cloudwatch-logs.png)

---

[Back to project overview](../README.md)
