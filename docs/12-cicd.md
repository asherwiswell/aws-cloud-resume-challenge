# Phase 12 — Continuous Integration and Continuous Deployment

## Overview

This phase implements automated Continuous Integration and
Continuous Deployment (CI/CD) pipelines using GitHub Actions.

The pipelines automate application testing, frontend deployment,
backend deployment, CloudFront cache invalidation, and Terraform
configuration validation.

AWS authentication is performed using OpenID Connect (OIDC),
eliminating the need to store long-lived AWS access keys in GitHub.

## Objectives

- Automate Python unit testing and code coverage reporting.
- Configure secure AWS authentication through GitHub OIDC.
- Implement least-privilege deployment IAM roles.
- Automate frontend deployments to Amazon S3.
- Automate CloudFront cache invalidation.
- Automate backend deployments to AWS Lambda.
- Separate infrastructure management from application deployment.
- Automate Terraform formatting and configuration validation.
- Verify deployment safety gates and pipeline recovery.

## Technologies Used

- GitHub Actions
- GitHub OpenID Connect (OIDC)
- AWS Identity and Access Management (IAM)
- AWS Security Token Service (STS)
- Amazon S3
- Amazon CloudFront
- AWS Lambda
- Terraform
- Python 3.12 and 3.13
- Pytest
- Pytest-cov
- AWS CLI
- YAML

## CI/CD Architecture

```mermaid
flowchart TD
    A[Local Development] --> B[GitHub Repository]

    B --> C[Python Tests Workflow]
    B --> D[Frontend Deployment Workflow]
    B --> E[Backend Deployment Workflow]
    B --> F[Terraform Validation Workflow]

    C --> G[Unit Tests and Coverage Report]

    D --> H[Frontend IAM Role via OIDC]
    H --> I[Amazon S3]
    I --> J[CloudFront Cache Invalidation]
    J --> K[Live Website]

    E --> L[Python 3.13 Unit Tests]
    L -->|Passed| M[Package Lambda Function]
    L -->|Failed| N[Deployment Skipped]
    M --> O[Backend IAM Role via OIDC]
    O --> P[AWS Lambda]

    F --> Q[Formatting Check]
    Q --> R[Provider Initialization]
    R --> S[Configuration Validation]
```

## GitHub Actions Workflows

| Workflow | File | Purpose |
|---|---|---|
| Python Tests | `python-tests.yml` | Automated unit testing and coverage reporting |
| Deploy Frontend | `deploy-frontend.yml` | S3 deployment and CloudFront invalidation |
| Deploy Backend | `deploy-backend.yml` | Python testing, packaging, and Lambda deployment |
| Terraform Validation | `terraform-validation.yml` | Infrastructure formatting and configuration validation |

All workflow files are located in `.github/workflows/`.

### Workflow Triggers

| Workflow | Push to Main | Pull Request | Manual Execution |
|---|---|---|---|
| Python Tests | Yes | Yes | Yes |
| Deploy Frontend | Yes | No | Yes |
| Deploy Backend | Yes | No | Yes |
| Terraform Validation | Yes | Yes | Yes |

Path-based filters limit automatic workflow execution to relevant
file changes.

Production deployment jobs are restricted to the main branch.

## Repository Preparation

The repository was prepared for cross-platform development and
automated workflow execution.

A `.gitattributes` file was introduced to enforce consistent
line endings for source code, Terraform configurations,
documentation, and GitHub Actions workflow files.

GitHub Actions workflow definitions were organized within
the `.github/workflows/` directory.

## AWS Authentication Using OIDC

An AWS IAM OpenID Connect identity provider was provisioned
using Terraform.

GitHub Actions requests a temporary OIDC identity token,
which AWS STS validates before issuing temporary AWS credentials.

### Authentication Flow

```mermaid
sequenceDiagram
    participant G as GitHub Actions
    participant O as GitHub OIDC Provider
    participant S as AWS STS
    participant A as AWS Resources

    G->>O: Request OIDC identity token
    O-->>G: Signed identity token
    G->>S: AssumeRoleWithWebIdentity
    S->>S: Validate token and IAM trust policy
    S-->>G: Temporary AWS credentials
    G->>A: Authorized deployment operations
```

### OIDC Security Configuration

- Identity provider: `token.actions.githubusercontent.com`
- Audience: `sts.amazonaws.com`
- Repository-specific trust policy
- Immutable GitHub owner and repository identifiers
- Main branch restriction
- Exact subject matching using `StringEquals`
- Temporary AWS credentials with a 900-second session duration
- No long-lived AWS access keys stored in GitHub

The IAM trust policy restricts role assumption to the authorized
repository and main branch.

![GitHub OIDC Provider](../screenshots/cicd/github-oidc-provider.png)

![OIDC Terraform Provisioning](../screenshots/cicd/github-oidc-terraform-apply.png)

## Deployment IAM Roles

Two separate IAM roles were provisioned using Terraform to
separate frontend and backend deployment permissions.

### Frontend Deployment Role

Role name: `CloudResumeGitHubFrontendRole`

The frontend role permits:

- Listing the designated S3 bucket.
- Uploading and retrieving objects within the designated bucket.
- Creating CloudFront cache invalidations.
- Retrieving CloudFront invalidation status.

Permissions are restricted to the project's S3 bucket and
CloudFront distribution.

### Backend Deployment Role

Role name: `CloudResumeGitHubBackendRole`

The backend role permits:

- Updating Lambda function code.
- Retrieving Lambda function information.
- Retrieving Lambda function configuration.

Permissions are restricted to the project's Lambda function.

The backend deployment role does not have direct DynamoDB
permissions or permission to modify Lambda infrastructure
configuration.

Both deployment roles use the repository-specific OIDC
trust policy.

![IAM Role Provisioning](../screenshots/cicd/github-iam-terraform-apply.png)

![Frontend Deployment Role](../screenshots/cicd/github-iam-frontend-role.png)

![Backend Deployment Role](../screenshots/cicd/github-iam-backend-role.png)

## GitHub Repository Variables

Repository variables provide environment-specific configuration
without hardcoding AWS resource identifiers in workflow files.

| Variable | Purpose |
|---|---|
| `AWS_REGION` | AWS deployment region |
| `AWS_FRONTEND_ROLE_ARN` | Frontend deployment IAM role |
| `AWS_BACKEND_ROLE_ARN` | Backend deployment IAM role |
| `S3_BUCKET_NAME` | Frontend storage bucket |
| `CLOUDFRONT_DISTRIBUTION_ID` | CloudFront distribution |
| `LAMBDA_FUNCTION_NAME` | Backend Lambda function |

These values are configuration identifiers rather than
authentication credentials.

## Automated Python Testing

The Python Tests workflow automatically executes the backend
unit test suite using Python 3.12.

The workflow performs the following operations:

1. Checks out the repository.
2. Configures the Python environment.
3. Installs development dependencies.
4. Executes Python unit tests.
5. Generates code coverage results.
6. Uploads the XML coverage report as a GitHub Actions artifact.

Coverage artifacts are retained for seven days.

The testing workflow does not require AWS authentication.

![Successful Python Tests](../screenshots/cicd/github-actions-python-tests-success.png)

![Python Coverage Report](../screenshots/cicd/github-actions-python-coverage.png)

## Automated Frontend Deployment

The frontend deployment workflow automatically publishes
website files to Amazon S3 when relevant changes are pushed
to the main branch.

### Deployment Process

1. Check out the repository.
2. Verify required frontend files exist and are not empty.
3. Authenticate with AWS using GitHub OIDC.
4. Assume the frontend deployment IAM role.
5. Verify the AWS identity.
6. Synchronize frontend files with Amazon S3.
7. Verify the deployed S3 objects.
8. Create a CloudFront cache invalidation.
9. Wait for the invalidation to complete.

The workflow does not modify S3 bucket security settings
or delete existing objects.

Deployment concurrency controls prevent simultaneous frontend
deployment jobs.

![Successful Frontend Deployment](../screenshots/cicd/github-actions-frontend-deploy-success.png)

![OIDC Authentication Verification](../screenshots/cicd/github-actions-oidc-authentication.png)

## Automated CloudFront Cache Invalidation

CloudFront cache invalidation was integrated into the frontend
deployment workflow to prevent outdated cached website content
from being served after deployment.

The workflow creates a wildcard invalidation for `/*` and
waits until CloudFront reports successful completion.

An end-to-end deployment test was performed by introducing
a temporary message into the website, committing the change,
and verifying that the updated content appeared on the live
website without manual S3 uploads or cache invalidation.

The temporary message was subsequently removed through the
same automated deployment process.

![Automated CloudFront Invalidation](../screenshots/cicd/github-actions-cloudfront-invalidation.png)

![Completed CloudFront Invalidation](../screenshots/cicd/cloudfront-invalidation-completed.png)

![End-to-End Frontend Deployment Test](../screenshots/cicd/frontend-cicd-deployment-test.png)

## Infrastructure and Application Ownership

Terraform and GitHub Actions have separate management
responsibilities to prevent conflicting application deployments.

| Component | Management Tool |
|---|---|
| AWS infrastructure | Terraform |
| IAM roles and policies | Terraform |
| Lambda runtime and configuration | Terraform |
| Lambda environment variables | Terraform |
| S3 bucket configuration | Terraform |
| CloudFront configuration | Terraform |
| Frontend application files | GitHub Actions |
| Lambda application code | GitHub Actions |
| CloudFront cache invalidation | GitHub Actions |

The Lambda Terraform resource uses a lifecycle configuration
to ignore changes to application deployment package arguments.

```hcl
lifecycle {
  ignore_changes = [
    filename,
    source_code_hash
  ]
}
```

Terraform retains the application package configuration for
initial resource creation, while routine application code
deployments are performed through GitHub Actions.

Terraform planning was performed before and after the
automated backend deployment to verify that the application
deployment did not introduce unintended infrastructure changes.

![Lambda Ownership Validation](../screenshots/cicd/terraform-lambda-ownership-validation.png)

## Automated Backend Deployment

The backend deployment workflow consists of two separate jobs:

1. Test Lambda Application
2. Deploy Backend to AWS Lambda

The deployment job depends on successful completion of the
testing job through the GitHub Actions `needs` configuration.

### Backend Testing

Python 3.13 is used to match the configured AWS Lambda runtime.

The workflow installs development dependencies and executes
the backend unit tests before deployment is permitted.

### Backend Deployment Process

1. Complete the Python unit test suite successfully.
2. Check out the repository in the deployment job.
3. Package `lambda_function.py` into a ZIP archive.
4. Authenticate with AWS through GitHub OIDC.
5. Assume the backend deployment IAM role.
6. Verify the AWS identity.
7. Update Lambda function code.
8. Wait for the function update to complete.
9. Verify Lambda deployment status.

The deployment package contains the Lambda application code
without unnecessary development dependencies.

The application uses the Python standard library and the
Boto3 SDK provided by the Lambda runtime.

The deployment workflow updates application code without
changing the Lambda runtime, execution role, memory,
timeout, or environment variables.

![Successful Backend Deployment](../screenshots/cicd/github-actions-backend-deploy-success.png)

![Lambda Deployment Verification](../screenshots/cicd/github-actions-lambda-deployment.png)

![Post-Deployment Terraform Validation](../screenshots/cicd/terraform-post-backend-deployment.png)

## Automated Terraform Validation

The Terraform Validation workflow automatically checks
infrastructure configuration changes.

The workflow performs:

1. Terraform installation.
2. Terraform version verification.
3. Recursive formatting checks.
4. Provider initialization.
5. Terraform configuration validation.

The following Terraform commands are used:

```bash
terraform fmt -check -recursive -diff
terraform init -backend=false -input=false -lockfile=readonly
terraform validate -no-color
```

The workflow uses the committed Terraform dependency lock
file to maintain consistent provider versions.

Terraform state remains locally managed.

Automated Terraform planning and applying are intentionally
excluded until an appropriate remote state management
strategy is implemented.

The validation workflow does not require AWS credentials
and does not modify deployed infrastructure.

![Successful Terraform Validation](../screenshots/cicd/github-actions-terraform-validation-success.png)

![Terraform Validation Output](../screenshots/cicd/github-actions-terraform-validate-output.png)

## Pipeline Safety and Recovery Testing

Controlled failure tests were performed to verify that
the CI/CD pipelines detect errors and enforce deployment
safety requirements.

### Backend Deployment Safety Gate

A temporary Python unit test was introduced that intentionally
failed.

The testing job detected the failure, and the dependent
Lambda deployment job was skipped.

The existing production application remained operational.

After removing the temporary test, both testing and deployment
workflows returned to successful operation.

![Backend Deployment Safety Gate](../screenshots/cicd/backend-deployment-safety-gate.png)

![Backend Pipeline Recovery](../screenshots/cicd/backend-pipeline-recovery.png)

### Terraform Formatting Validation

A temporary formatting inconsistency was introduced into
the Terraform configuration.

The automated formatting check detected the inconsistency
and prevented subsequent validation steps from executing.

The formatting was corrected using `terraform fmt`, and the
validation workflow returned to successful operation.

No infrastructure changes were applied during this test.

![Terraform Formatting Failure](../screenshots/cicd/terraform-formatting-failure.png)

## Troubleshooting and Resolutions

### Windows-Specific Python Dependency

**Issue:** The Python testing workflow failed during dependency
installation because `pywin32` is unavailable on Linux.

**Root Cause:** The development dependency file was originally
generated from a Windows Python environment.

**Resolution:** A platform-specific environment marker was
added to the dependency.

```text
pywin32==312; sys_platform == "win32"
```

**Result:** Dependencies could be installed successfully on
both Windows and Linux environments.

### GitHub Actions Node.js Runtime Compatibility

**Issue:** GitHub Actions generated warnings indicating that
certain actions targeted the deprecated Node.js 20 runtime.

**Root Cause:** Earlier action versions used an outdated
JavaScript runtime.

**Resolution:** The affected actions were upgraded to
Node.js 24-compatible versions.

| Action | Updated Version |
|---|---|
| `actions/checkout` | v5 |
| `actions/setup-python` | v6 |
| `actions/upload-artifact` | v6 |

**Result:** The Python testing workflow completed successfully
without Node.js runtime deprecation warnings.

### AWS OIDC Authentication Failure

**Issue:** The frontend deployment workflow failed with:

```text
Not authorized to perform sts:AssumeRoleWithWebIdentity
```

**Root Cause:** The IAM trust policy expected a repository
subject containing only the GitHub owner and repository names.
The actual OIDC token subject also contained immutable owner
and repository identifiers.

**Troubleshooting Process:**

1. Verified the IAM trust policy.
2. Verified the AWS OIDC identity provider.
3. Verified the GitHub repository and branch.
4. Inspected selected OIDC token claims without exposing
   the authentication token.
5. Compared the actual subject claim with the expected
   IAM trust policy condition.

**Resolution:** The shared Terraform-managed IAM trust policy
was updated to match the actual immutable repository subject.

Both deployment IAM roles were updated without introducing
wildcard permissions or relaxing the main branch restriction.

Temporary diagnostic code was removed after successful
authentication was confirmed.

**Result:** GitHub Actions successfully assumed the AWS
deployment roles using temporary OIDC credentials.

### Expired Local AWS Credentials

**Issue:** Local AWS CLI commands failed with
`InvalidClientTokenId`.

**Root Cause:** Local temporary AWS session credentials
had become invalid.

**Resolution:** Expired environment credentials were cleared,
and a new temporary MFA-authenticated session was established.

**Result:** Local AWS CLI functionality was restored.

This issue was independent of GitHub Actions OIDC
authentication.

### Cross-Platform Terraform Provider Checksums

**Issue:** Terraform validation failed in GitHub Actions
because installed provider packages did not match the
checksums recorded in the dependency lock file.

**Root Cause:** The dependency lock file did not contain
the required package checksums for the Linux CI environment.

**Resolution:** Provider checksums were generated for both
Windows and Linux AMD64 platforms.

```bash
terraform providers lock \
  -platform=windows_amd64 \
  -platform=linux_amd64
```

The updated dependency lock file was committed without
changing the existing provider versions.

**Result:** Terraform initialization and validation completed
successfully in both environments while retaining read-only
lock file enforcement in CI.

## Security Considerations

- AWS authentication uses temporary OIDC credentials.
- No permanent AWS access keys are stored in GitHub.
- IAM trust policies restrict repository and branch identity.
- Separate deployment roles limit AWS resource permissions.
- Production deployment jobs are restricted to the main branch.
- OIDC permissions are limited to deployment jobs.
- Repository checkout credentials are not persisted.
- Testing and Terraform validation do not require AWS credentials.
- Failed backend tests prevent Lambda deployment.
- Deployment concurrency controls reduce conflicting updates.
- Terraform state and temporary plan files are excluded from Git.
- Automated Terraform apply and destroy operations are excluded.
- S3 public access restrictions remain unchanged.
- Temporary OIDC diagnostic code has been removed.

### Current Security Limitations

- Both deployment IAM roles trust the same repository and
  main branch identity rather than individual workflows.
- GitHub Actions dependencies use major-version tags rather
  than immutable commit SHA references.
- Terraform state remains locally managed.
- Automated deployment rollback is not implemented.
- Automated validation does not replace infrastructure
  planning, security scanning, or production monitoring.

These limitations represent opportunities for future
pipeline hardening.

## Validation Results

| Validation | Result |
|---|---|
| Automated Python unit testing | Passed |
| Code coverage artifact generation | Passed |
| GitHub OIDC authentication | Passed |
| Frontend IAM role assumption | Passed |
| Backend IAM role assumption | Passed |
| Automated S3 deployment | Passed |
| CloudFront cache invalidation | Passed |
| End-to-end frontend deployment | Passed |
| Python 3.13 runtime compatibility | Passed |
| Automated Lambda deployment | Passed |
| Post-deployment Terraform plan | No changes |
| Automated Terraform validation | Passed |
| Backend deployment safety gate | Passed |
| Backend pipeline recovery | Passed |
| Terraform formatting enforcement | Passed |
| Terraform validation recovery | Passed |
| Live website functionality | Passed |

## Skills Demonstrated

- CI/CD pipeline design and implementation
- GitHub Actions workflow development
- YAML configuration
- AWS identity federation
- OpenID Connect authentication
- AWS STS temporary credentials
- Least-privilege IAM policy design
- Automated Python testing
- Code coverage artifact management
- Automated S3 application deployment
- CloudFront cache invalidation
- Lambda application packaging and deployment
- Infrastructure as Code validation
- Terraform lifecycle management
- Cross-platform dependency management
- Terraform provider dependency locking
- Deployment safety gates
- Pipeline failure testing and recovery
- CI/CD troubleshooting
- Technical documentation

## Final Security Review

A final security and functionality review was performed
following CI/CD implementation and controlled failure testing.

The review verified:

- Repository-specific OIDC trust policies.
- Main branch restrictions for AWS role assumption.
- Separate frontend and backend deployment permissions.
- Absence of permanent AWS credentials in GitHub Secrets.
- Exclusion of sensitive local files from version control.
- Successful Terraform formatting and configuration validation.
- No unintended Terraform infrastructure changes.
- Successful local Python unit testing.
- Successful execution of all four GitHub Actions workflows.
- Continued functionality of the live website and visitor counter.

![Final GitHub Actions Workflow Status](../screenshots/cicd/github-actions-final-workflow-status.png)

The review confirmed that the implemented CI/CD pipelines
operate successfully within the documented security scope
and current implementation limitations.

## Outcome

This phase established automated CI/CD pipelines for the
Cloud Resume Challenge application.

Frontend and backend application changes can now be tested
and deployed automatically through GitHub Actions using
temporary AWS credentials.

Terraform continues to manage the underlying AWS
infrastructure, while automated validation workflows
verify infrastructure configuration consistency.

Controlled failure testing demonstrated that the pipelines
detect errors and prevent backend deployment when required
tests fail.

The completed implementation provides a repeatable and
security-conscious application deployment process.
