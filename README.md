# AWS Cloud Resume Challenge

![AWS](https://img.shields.io/badge/AWS-232F3E?style=for-the-badge)
![Terraform](https://img.shields.io/badge/Terraform-844FBA?style=for-the-badge&logo=terraform&logoColor=white)
![Python](https://img.shields.io/badge/Python-Backend-3776AB)
![JavaScript](https://img.shields.io/badge/JavaScript-F7DF1E?style=for-the-badge&logo=javascript&logoColor=black)
![pytest](https://img.shields.io/badge/pytest-Testing-0A9EDC)
![Status](https://img.shields.io/badge/Status-Complete-brightgreen)
![Release](https://img.shields.io/github/v/release/asherwiswell/aws-cloud-resume-challenge)

[![Python Tests](https://github.com/asherwiswell/aws-cloud-resume-challenge/actions/workflows/python-tests.yml/badge.svg?branch=main)](https://github.com/asherwiswell/aws-cloud-resume-challenge/actions/workflows/python-tests.yml)
[![Frontend Deployment](https://github.com/asherwiswell/aws-cloud-resume-challenge/actions/workflows/deploy-frontend.yml/badge.svg?branch=main)](https://github.com/asherwiswell/aws-cloud-resume-challenge/actions/workflows/deploy-frontend.yml)
[![Backend Deployment](https://github.com/asherwiswell/aws-cloud-resume-challenge/actions/workflows/deploy-backend.yml/badge.svg?branch=main)](https://github.com/asherwiswell/aws-cloud-resume-challenge/actions/workflows/deploy-backend.yml)
[![Terraform Validation](https://github.com/asherwiswell/aws-cloud-resume-challenge/actions/workflows/terraform-validation.yml/badge.svg?branch=main)](https://github.com/asherwiswell/aws-cloud-resume-challenge/actions/workflows/terraform-validation.yml)


## Overview

The AWS Cloud Resume Challenge is an end-to-end cloud computing portfolio project demonstrating the design, deployment, security, automation, monitoring, and maintenance of a publicly accessible serverless application on Amazon Web Services.

The application hosts a professional résumé website using Amazon S3 and CloudFront, with a serverless visitor counter powered by API Gateway, AWS Lambda, and DynamoDB.

The underlying infrastructure is managed through Terraform, while GitHub Actions provides automated application testing, infrastructure validation, and secure continuous deployment using OpenID Connect authentication.

Operational visibility is provided through CloudWatch metrics, alarms, dashboards, Logs Insights, and Amazon SNS notifications.

**Live Website:** [asherwiswell.com](https://asherwiswell.com)

![Live Resume Website](screenshots/dns/custom-domain-website.png)

## Table of Contents

- [Key Accomplishments](#key-accomplishments)
- [Cloud Architecture](#cloud-architecture)
- [Technologies Used](#technologies-used)
- [Infrastructure as Code](#infrastructure-as-code)
- [Continuous Integration and Continuous Deployment](#continuous-integration-and-continuous-deployment)
- [Monitoring and Observability](#monitoring-and-observability)
- [Security Considerations](#security-considerations)
- [Automated Testing](#automated-testing)
- [Troubleshooting Highlights](#troubleshooting-highlights)
- [Project Structure](#project-structure)
- [Implementation Documentation](#implementation-documentation)
- [Skills Demonstrated](#skills-demonstrated)
- [Project Status](#project-status)
- [References](#references)

## Key Accomplishments

- Designed and deployed a publicly accessible serverless AWS application.
- Implemented secure static website hosting using Amazon S3, CloudFront, and Origin Access Control.
- Configured custom domain integration, DNS resolution, HTTPS encryption, and AWS WAF protection.
- Developed a Python-based serverless visitor counter using API Gateway, Lambda, and DynamoDB.
- Implemented six automated Python unit tests using pytest and Moto.
- Imported 28 existing AWS resources into Terraform and expanded the managed infrastructure to 50 resources.
- Developed four GitHub Actions workflows for automated testing, deployment, and infrastructure validation.
- Implemented GitHub OIDC authentication with dedicated, resource-scoped AWS deployment roles.
- Configured seven CloudWatch alarms, an eight-widget monitoring dashboard, five saved Logs Insights queries, and SNS notifications.
- Validated infrastructure consistency through Terraform execution plans.
- Investigated application deployment integrity using SHA-256 comparisons, Git object hashing, and cross-platform line-ending analysis.
- Demonstrated technical troubleshooting through application debugging, IAM configuration analysis, deployment recovery, and controlled operational testing.
- Produced comprehensive implementation documentation covering all 14 project phases.

## Cloud Architecture

```mermaid
flowchart TD
    U[Website Visitor]
    DNS[Amazon Route 53]
    CF[Amazon CloudFront]
    ACM[AWS Certificate Manager]
    S3[Private Amazon S3 Bucket]
    API[Amazon API Gateway]
    L[AWS Lambda - Python]
    DB[Amazon DynamoDB]
    IAM[AWS IAM]
    CW[Amazon CloudWatch]
    AL[CloudWatch Alarms]
    DASH[CloudWatch Dashboard]
    LI[CloudWatch Logs Insights]
    SNS[Amazon SNS]
    EMAIL[Email Notifications]

    U -. DNS Resolution .-> DNS
    DNS -. Alias Records .-> CF
    U -->|HTTPS| CF
    ACM -. TLS Certificate .-> CF
    CF -->|Signed OAC Requests| S3
    U -->|HTTPS POST - Visitor Counter| API
    API -->|Lambda Invocation| L
    L -->|Atomic Counter Update| DB
    IAM -. Execution Role and Permissions .-> L

    L -->|Metrics and Logs| CW
    API -->|Metrics| CW
    DB -->|Metrics| CW

    CW --> AL
    CW --> DASH
    CW --> LI
    AL --> DASH
    AL --> SNS
    SNS --> EMAIL
```

The frontend is delivered through CloudFront using a private S3 origin. JavaScript running in the visitor's browser communicates with an HTTPS API, which invokes a Python Lambda function to update the visitor counter stored in DynamoDB.

The visitor counter records successful counter requests rather than unique website visitors.

## Technologies Used

| Technology | Purpose | Status |
|---|---|---|
| HTML, CSS, JavaScript | Responsive frontend and API integration | Implemented |
| Amazon S3 | Private website storage | Implemented |
| Amazon CloudFront | Content delivery and origin security | Implemented |
| Amazon Route 53 | DNS management | Implemented |
| AWS Certificate Manager | TLS certificate management | Implemented |
| Amazon DynamoDB | NoSQL visitor counter storage | Implemented |
| AWS Lambda | Serverless backend processing | Implemented |
| Amazon API Gateway | HTTP API and Lambda integration | Implemented |
| AWS IAM | Identity and access management | Implemented |
| AWS WAF | CloudFront-associated web protection | Implemented |
| Python and Boto3 | Backend development and AWS integration | Implemented |
| pytest, Moto, pytest-cov | Automated testing and code coverage | Implemented |
| Terraform | Infrastructure as Code | Implemented |
| Git and GitHub | Source control and documentation | Implemented |
| GitHub Actions | CI/CD automation | Implemented |
| GitHub OIDC and AWS STS | Identity federation and temporary deployment credentials | Implemented |
| CloudWatch Alarms | Infrastructure and application monitoring | Implemented |
| CloudWatch Logs Insights | Log analysis and operational troubleshooting | Implemented |
| Amazon CloudWatch | Application metrics, execution logging, and log retention | Implemented |
| Amazon CloudWatch Dashboards | Centralized monitoring | Implemented |
| Amazon SNS | Automated email notifications | Implemented |

## Infrastructure as Code

The existing AWS infrastructure was transitioned from manual provisioning to Terraform management using an incremental resource adoption strategy.

Rather than recreating deployed infrastructure, existing resources were discovered using the AWS CLI, represented in Terraform configuration files, and imported into Terraform state.

Execution plans were reviewed before applying changes to minimize the risk of unintended infrastructure modifications.

| Infrastructure Metric | Result |
|---|---:|
| Existing AWS resources adopted into Terraform | 28 |
| Additional CI/CD resources provisioned | 7 |
| Additional monitoring resources provisioned | 15 |
| Terraform-managed resources | 50 |
| Terraform data sources | 2 |
| Terraform outputs | 16 |
| Existing resources destroyed during migration | 0 |
| Final configuration validation | Successful |
| Final infrastructure plan | No changes |

![Terraform Final Validation](screenshots/final-review/terraform-project-final-validation.png)

Terraform configurations are organized by AWS service and use implicit resource dependencies, reusable references, lifecycle protection for selected critical resources, and provider dependency management.

Terraform manages infrastructure and Lambda configuration, while GitHub Actions manages frontend files and routine Lambda code deployments. Lambda lifecycle settings prevent Terraform from reverting routine application package changes.

Terraform currently uses local state. State files, saved execution plans, credentials, and generated deployment packages are excluded from version control.

The external domain registration, CloudFront pricing subscription, associated WAF configuration, frontend website objects, routine Lambda code deployments, and live DynamoDB counter data remain outside the current Terraform management scope.

**Detailed documentation:** [Terraform Infrastructure as Code](docs/11-terraform.md)

## Continuous Integration and Continuous Deployment

GitHub Actions provides automated testing, application
deployment, and infrastructure configuration validation.

### Automated Workflows

| Workflow | Responsibility |
|---|---|
| Python Tests | Unit testing and code coverage reporting |
| Frontend Deployment | S3 deployment and CloudFront cache invalidation |
| Backend Deployment | Python testing and Lambda code deployment |
| Terraform Validation | Infrastructure formatting and configuration validation |

### CI/CD Architecture

```mermaid
flowchart TD
    A[GitHub Repository] --> B[GitHub Actions]

    B --> C[Python Tests and Coverage]
    B --> D[Frontend Deployment]
    B --> E[Backend Deployment]
    B --> F[Terraform Validation]

    D --> G[AWS OIDC Frontend Role]
    G --> H[Amazon S3]
    H --> I[CloudFront Invalidation]

    E --> J[Python Unit Tests]
    J -->|Passed| K[AWS OIDC Backend Role]
    J -->|Failed| L[Deployment Skipped]
    K --> M[AWS Lambda]
```

### Deployment Security

- Temporary AWS authentication through GitHub OIDC
- Repository-specific and branch-specific IAM trust policies
- Separate frontend and backend deployment IAM roles
- No permanent AWS access keys stored in GitHub
- Automated testing before backend deployment
- Separation of infrastructure and application management

### Workflow Execution and Safety

- Path-based triggers limit automatic workflow execution to relevant changes.
- Python testing and Terraform validation also run on relevant pull requests.
- Production deployments are restricted to the main branch.
- Backend tests run on Python 3.13 to match the Lambda runtime.
- Deployment jobs use concurrency controls to prevent overlapping deployments of the same component.
- Terraform validation checks formatting and configuration without AWS credentials or infrastructure changes.
- Automated Terraform plan and apply are intentionally excluded while state remains locally managed.

Controlled failure testing confirmed that failed backend tests skip Lambda deployment and that incorrect Terraform formatting fails the validation workflow. Both pipelines were restored successfully after testing.

### Deployment Verification

![Successful Backend CI/CD Pipeline](screenshots/cicd/github-actions-backend-deploy-success.png)

### Application Deployment Integrity

Deployed application source files were retrieved directly
from Amazon S3 and AWS Lambda for integrity verification.

Cross-platform line-ending differences were investigated
using SHA-256 hashes, normalized source comparisons,
and Git object hashing.

![Application Deployment Integrity](screenshots/final-review/application-deployment-integrity.png)


Detailed implementation, troubleshooting, and pipeline safety
testing are documented in
[Phase 12 — CI/CD](docs/12-cicd.md).

## Monitoring and Observability

The application implements centralized monitoring and
automated operational alerting using Amazon CloudWatch
and Amazon SNS.

All newly provisioned monitoring infrastructure is
managed through Terraform.

### CloudWatch Alarms

| AWS Service | Monitored Metrics |
|---|---|
| Lambda | Errors, Throttles, Duration |
| API Gateway | 5xx, Latency |
| DynamoDB | WriteThrottleEvents, SystemErrors |

Seven CloudWatch alarms provide operational visibility
across the application's backend services.

Amazon SNS delivers email notifications when alarms
transition into ALARM and OK states.

### Centralized Monitoring Dashboard

A centralized CloudWatch dashboard provides visibility
into application traffic, execution performance,
database activity, operational errors, and alarm states.

![CloudWatch Monitoring Dashboard](screenshots/monitoring/cloudwatch-monitoring-dashboard.png)

### Logs Insights

Five reusable CloudWatch Logs Insights queries support:

- Lambda execution analysis.
- Application error investigation.
- Execution performance analysis.
- Slow execution identification.
- Memory utilization analysis.

### Monitoring Validation

Controlled alarm testing verified notification delivery
and automatic alarm recovery without intentionally
disrupting the live application.

Detailed implementation documentation is available in
[Phase 13 — CloudWatch Monitoring and Alarms](docs/13-monitoring.md).

## Security Considerations

### Storage and Data Protection

- Private S3 bucket with Block Public Access enabled.
- Server-side encryption using SSE-S3.
- S3 bucket versioning for recovery from accidental overwrites and deletions.
- DynamoDB encryption at rest and deletion protection.

### Network and Transport Security

- CloudFront Origin Access Control using signed requests.
- S3 bucket policy restricted to the designated CloudFront distribution.
- HTTP-to-HTTPS redirection.
- ACM-managed TLS certificate with DNS validation.
- HTTPS communication between the frontend and backend.
- Existing CloudFront WAF association preserved.

### Identity and Access Management

- Dedicated Lambda execution role.
- Least-privilege DynamoDB permissions restricted to the designated table.
- Temporary AWS credentials through IAM role assumption.
- GitHub OIDC federation using short-lived AWS STS credentials.
- Exact repository and main branch trust conditions using immutable GitHub identifiers.
- Separate frontend and backend deployment roles with resource-specific permissions.
- No long-lived AWS access keys stored in GitHub.
- Resource-based Lambda invocation permissions for API Gateway.
- No direct database access from the frontend.
- No hardcoded AWS credentials in application source code.

### API and Application Security

- No public Lambda Function URL.
- CORS configured for both custom website origins.
- API throttling to reduce excessive request rates.
- JSON response validation and graceful frontend error handling.
- Backend exception details recorded in CloudWatch.

The visitor counter API intentionally permits unauthenticated requests. CORS controls browser-based cross-origin access, while throttling provides best-effort rate limiting. Neither is a substitute for API authentication.

### Development and Infrastructure Security

- Automated testing using mocked AWS services.
- Temporary MFA-authenticated credentials used during Terraform implementation.
- Terraform state and saved execution plans excluded from version control.
- Local environment files and generated deployment packages excluded from version control.
- Lifecycle destruction protection for selected critical infrastructure resources.
- OIDC token permissions restricted to deployment jobs.
- Repository checkout credentials are not persisted by CI/CD workflows.
- Automated backend testing enforced before Lambda deployment.
- Credential-free Terraform formatting and configuration validation.
- Committed Terraform provider lock file with Windows and Linux checksums.
- Separation of infrastructure management from application code deployment.
- Production deployment jobs restricted to the main branch.

### Monitoring and Operational Security

- Sensitive notification email address excluded from
  version control.
- Monitoring dashboards require AWS authentication.
- SNS topic access permissions reviewed.
- CloudWatch alarm actions restricted to the intended
  SNS notification topic.
- Lambda execution logs retained for 30 days.
- Sensitive notification links removed from public
  documentation screenshots.
- Monitoring infrastructure validated through Terraform
  and GitHub Actions.

### Current Security Limitations

Both deployment roles trust the same repository and main branch identity rather than individual workflows. GitHub Actions dependencies use major-version tags rather than immutable commit SHAs. Terraform state remains local, and automated rollback is not implemented. These are opportunities for future hardening.

The monitoring SNS topic does not currently use topic-level server-side encryption. Sensitive Terraform input values may remain present in local state files despite being
excluded from version control. Additional security hardening could include encrypted remote state storage and KMS-based SNS encryption.

## Automated Testing

The Python backend includes automated tests using pytest and Moto. AWS services are mocked locally, allowing tests to run without production AWS credentials or deployed infrastructure.

Testing covers:

- Successful Lambda function execution.
- Persistent visitor counter increments.
- JSON response formatting.
- Database exception handling.
- Application behavior during simulated failures.
- Python code coverage analysis.

![Automated Python Tests](screenshots/testing/pytest-success.png)

### Run Tests Locally

From the project root, create a Python virtual environment:

```powershell
py -m venv .venv
```

Install testing dependencies:

```powershell
.\.venv\Scripts\python.exe -m pip install -r requirements-dev.txt
```

Run automated tests:

```powershell
.\.venv\Scripts\python.exe -m pytest -v
```

Generate a code coverage report:

```powershell
.\.venv\Scripts\python.exe -m pytest --cov=backend --cov-report=term-missing
```

**Detailed documentation:** [Python Unit Testing](docs/10-python-testing.md)

Local administrative AWS access currently relies on an
IAM user with MFA-authenticated temporary session
credentials. Future improvements could include migrating
administrative access to federated identity management
and eliminating long-lived local access keys.

The project has undergone configuration and security
control reviews but has not undergone a formal penetration
test or independent security certification.

## Troubleshooting Highlights

### API Gateway CORS Issue

During infrastructure validation, the visitor counter was found to work on the primary domain but not the www subdomain.

The issue was traced to the API Gateway CORS configuration, which permitted only the primary website origin.

The Terraform configuration was updated to allow both origins. The change was reviewed, applied, and verified through end-to-end browser testing.

**Skills demonstrated:** API troubleshooting, CORS, browser Developer Tools, Terraform configuration management, and controlled infrastructure changes.

### Lambda Deployment Package Integrity

During Terraform adoption, the existing Lambda deployment package was downloaded and compared with the local Python source code.

SHA-256 hashes and source code comparisons were used to verify integrity. The Terraform Archive provider was then configured to generate deployment packages from the local source.

A controlled Lambda redeployment was performed and application functionality was verified.

**Skills demonstrated:** AWS CLI, package management, SHA-256 integrity verification, Terraform providers, and serverless deployment troubleshooting.

### CloudFront Configuration Reconciliation

An initial Terraform import plan identified an unintended change to the existing CloudFront origin configuration.

The Terraform configuration was reconciled with the deployed Origin Access Control configuration before applying the import.

The resulting execution plan imported both CloudFront resources without modifying the deployed infrastructure.

**Skills demonstrated:** Terraform execution plan analysis, configuration reconciliation, infrastructure adoption, and change management.

### DNS and Custom Domain Integration

A custom domain was registered through an external registrar and integrated with AWS Route 53.

DNS delegation, certificate validation, IPv4 and IPv6 alias records, and HTTPS connectivity were configured and verified using DNS lookup and HTTP testing tools.

**Skills demonstrated:** DNS management, authoritative name servers, TLS certificates, domain delegation, and network troubleshooting.

### Cross-Platform Python Dependencies

The Python testing workflow failed on Ubuntu because the development dependency file included the Windows-only `pywin32` package. A platform-specific environment marker was added so the package is installed only on Windows.

**Skills demonstrated:** Python dependency management, cross-platform compatibility, and CI troubleshooting.

### GitHub Actions Runtime Compatibility

Node.js runtime deprecation warnings were resolved by updating affected GitHub Actions to Node.js 24-compatible versions.

**Skills demonstrated:** CI/CD dependency maintenance and runtime compatibility troubleshooting.

### GitHub OIDC Authentication Failure

AWS STS initially rejected the GitHub Actions role assumption request. Selected OIDC token claims were inspected without exposing the token, revealing that the subject included immutable GitHub owner and repository identifiers. The Terraform-managed trust policy was updated to match the exact subject without relaxing the repository or branch restrictions.

**Skills demonstrated:** Identity federation, IAM trust policy troubleshooting, OIDC token claim analysis, and controlled Terraform updates.

### Terraform Provider Checksum Mismatch

Terraform validation failed on the Linux runner because the installed provider packages did not match the checksums recorded in the dependency lock file. Provider checksums were generated for Windows and Linux AMD64 using `terraform providers lock`, preserving the existing provider versions and read-only lock file enforcement in CI.

**Skills demonstrated:** Terraform provider dependency locking, cross-platform infrastructure tooling, and CI troubleshooting.

### CloudWatch Metric Dimensions and Alarm Configuration

During monitoring implementation, service-specific CloudWatch
metrics and dimension combinations were evaluated across
Lambda, API Gateway, and DynamoDB.

The alarm configurations were tailored to the HTTP API,
Lambda function, and DynamoDB UpdateItem operation. Missing
metric data was configured as non-breaching to accommodate
the application's intermittent traffic patterns.

Metric configurations and alarm states were verified using
the AWS CLI and CloudWatch console.

**Skills demonstrated:** CloudWatch metric analysis, metric
dimensions, alarm configuration, serverless monitoring,
and Terraform resource management.

### Lambda Performance and Log Analysis

CloudWatch Logs Insights queries were developed to analyze
Lambda execution reports, identify potential application
errors, investigate slow executions, and evaluate memory
utilization.

Execution duration statistics, including average, maximum,
and 95th percentile measurements, were used to establish
visibility into application performance.

Five reusable query definitions were provisioned through
Terraform and validated against existing Lambda logs.

**Skills demonstrated:** Log analysis, CloudWatch Logs
Insights, query development, performance analysis,
resource utilization, and operational troubleshooting.

### Controlled Alarm Testing and Notification Recovery

Controlled alarm state changes were performed across Lambda,
API Gateway, and DynamoDB to validate the monitoring
notification system without disrupting the live application.

CloudWatch alarm history and SNS email notifications were
reviewed to verify alarm transitions, notification delivery,
and automatic recovery to the OK state.

Application functionality and Terraform infrastructure
consistency were verified following testing. Actual metric
threshold breaches were not induced during these tests.

**Skills demonstrated:** Operational testing, incident
response validation, CloudWatch alarm history analysis,
SNS notification troubleshooting, and non-disruptive
change management.

### Frontend JavaScript and Missing Asset Troubleshooting

Final browser-based application validation identified a JavaScript declaration error caused by duplicate script references, along with a failed favicon request.

Browser developer tools and PowerShell source inspection were used to identify the underlying issues. The duplicate script reference was removed, and a lightweight SVG favicon was created and explicitly referenced in the HTML document.

The corrections were deployed through the existing GitHub Actions frontend deployment workflow.

Additional browser console warnings were investigated through isolated browser testing, suggesting that certain warnings originated from the local browser environment rather than the deployed application.

**Skills demonstrated:** Browser developer tools, JavaScript troubleshooting, HTML debugging, environmental isolation, root cause analysis, and automated deployment.

### Terraform Refresh-Only Exit Code Discrepancy

During final infrastructure validation, a Terraform refresh-only plan reported no infrastructure drift but returned a detailed exit code of 2.

A standard Terraform execution plan was performed to independently verify infrastructure consistency.

The standard plan reported no changes and returned the expected exit code of 0. No infrastructure modifications were required, and the underlying cause of the refresh-only discrepancy was not definitively established.

**Skills demonstrated:** Terraform drift detection, CLI exit code analysis, infrastructure validation, and non-destructive troubleshooting.

### Cross-Platform Deployment Integrity Verification

Final SHA-256 comparisons between local application source files and deployed S3 and Lambda files initially reported hash mismatches.

Git line-ending inspection revealed that the Windows working directory used CRLF line endings while committed source files used LF line endings.

After normalizing line endings in memory, all four frontend files and the Lambda source file were confirmed to contain matching decoded source content.

Git object hashing without normalization filters was used to perform exact comparisons against the committed repository source. The deployed Lambda source matched its committed Git object exactly.

The investigation did not require application redeployment or infrastructure changes.

**Skills demonstrated:** SHA-256 integrity verification, Git object hashing, line-ending normalization, cross-platform development, CI/CD troubleshooting, and deployed application validation.

### CloudWatch Logs Insights API Parameter Validation

A CloudWatch Logs Insights query definition lookup initially failed because the query-name prefix contained a trailing forward slash.

The AWS CLI error was analyzed, and the query prefix was corrected without modifying the underlying saved query definitions.

**Skills demonstrated:** AWS CLI troubleshooting, API error interpretation, parameter validation, and non-destructive problem resolution.

## Project Structure

```text
aws-cloud-resume-challenge/
├── .github/
│   └── workflows/
│       ├── python-tests.yml
│       ├── deploy-frontend.yml
│       ├── deploy-backend.yml
│       └── terraform-validation.yml
├── frontend/
│   ├── favicon.svg
│   ├── index.html
│   ├── styles.css
│   └── script.js
├── backend/
│   ├── __init__.py
│   └── lambda_function.py
├── terraform/
│   ├── versions.tf
│   ├── providers.tf
│   ├── variables.tf
│   ├── dynamodb.tf
│   ├── s3.tf
│   ├── iam.tf
│   ├── lambda.tf
│   ├── cloudwatch.tf
│   ├── api_gateway.tf
│   ├── acm.tf
│   ├── route53.tf
│   ├── cloudfront.tf
│   ├── imports.tf
│   ├── outputs.tf
│   ├── sns.tf
│   ├── alarms.tf
│   ├── dashboard.tf
│   ├── logs_insights.tf
│   ├── main.tf
│   ├── github_oidc.tf
│   ├── github_iam.tf
│   └── .terraform.lock.hcl
├── tests/
│   └── test_lambda_function.py
├── docs/
│   ├── terraform/
│   │   ├── 01-environment-setup.md
│   │   ├── 02-dynamodb.md
│   │   ├── 03-s3.md
│   │   ├── 04-iam.md
│   │   ├── 05-lambda-cloudwatch.md
│   │   ├── 06-api-gateway.md
│   │   ├── 07-acm-route53.md
│   │   ├── 08-cloudfront.md
│   │   └── 09-final-validation.md
│   ├── 01-project-setup.md
│   ├── 02-frontend.md
│   ├── 03-s3-storage.md
│   ├── 04-cloudfront.md
│   ├── 05-custom-domain.md
│   ├── 06-dynamodb.md
│   ├── 07-lambda.md
│   ├── 08-api-gateway.md
│   ├── 09-visitor-counter.md
│   ├── 10-python-testing.md
│   ├── 11-terraform.md
│   ├── 12-cicd.md
│   ├── 13-monitoring.md
│   └── 14-final-review.md
├── screenshots/
│   ├── api-gateway/
│   ├── cicd/
│   ├── cloudfront/
│   ├── dns/
│   ├── dynamodb/
│   ├── final-review/
│   ├── lambda/
│   ├── monitoring/
│   ├── s3/
│   ├── terraform/
│   ├── testing/
│   └── visitor-counter/
├── .gitignore
├── .gitattributes
├── requirements-dev.txt
└── README.md
```

## Implementation Documentation

Detailed implementation procedures, configuration screenshots, and verification results are organized by project phase.

| Phase | Documentation | Status |
|---|---|---|
| 1 | [Project Setup](docs/01-project-setup.md) | Complete |
| 2 | [Frontend Development](docs/02-frontend.md) | Complete |
| 3 | [Amazon S3 Deployment](docs/03-s3-storage.md) | Complete |
| 4 | [CloudFront and HTTPS](docs/04-cloudfront.md) | Complete |
| 5 | [Custom Domain, Route 53 and ACM](docs/05-custom-domain.md) | Complete |
| 6 | [Amazon DynamoDB](docs/06-dynamodb.md) | Complete |
| 7 | [AWS Lambda and Python](docs/07-lambda.md) | Complete |
| 8 | [Amazon API Gateway](docs/08-api-gateway.md) | Complete |
| 9 | [JavaScript Visitor Counter](docs/09-visitor-counter.md) | Complete |
| 10 | [Python Unit Testing](docs/10-python-testing.md) | Complete |
| 11 | [Terraform Infrastructure as Code](docs/11-terraform.md) | Complete |
| 12 | [GitHub Actions CI/CD](docs/12-cicd.md) | Complete |
| 13 | [CloudWatch Monitoring and Alarms](docs/13-monitoring.md) | Complete |
| 14 | [Final Documentation and Project Review](docs/14-final-review.md) | Complete |

## Skills Demonstrated

| Category | Technical Skills |
|---|---|
| Cloud Infrastructure | AWS resource provisioning, serverless architecture, CDN configuration, cloud cost management |
| Networking | DNS, HTTPS, TLS certificates, DNS delegation, HTTP troubleshooting |
| Cloud Security | IAM policies, trust relationships, least privilege, encryption, resource-based policies, OIDC federation, AWS STS |
| Infrastructure as Code | Terraform imports, state management, execution plans, provider dependency locking, lifecycle management, drift detection, automated configuration validation |
| Backend Development | Python, Boto3, Lambda, HTTP APIs, JSON, exception handling |
| Database Management | DynamoDB, NoSQL design, partition keys, atomic updates |
| Frontend Development | HTML, CSS, JavaScript, Fetch API, asynchronous programming |
| Testing | pytest, Moto, fixtures, assertions, code coverage, coverage artifacts, failure simulation, deployment safety gate testing |
| Monitoring and Troubleshooting | CloudWatch Metrics, CloudWatch Logs, CloudWatch Alarms, CloudWatch Dashboards, Logs Insights, SNS notifications, performance analysis, controlled alarm testing, browser developer tools, AWS CLI troubleshooting, root cause analysis |
| Development Practices | Git, GitHub, cross-platform dependency management, Git line-ending normalization, Git object hashing, SHA-256 integrity verification, technical documentation, controlled deployments |
| CI/CD and DevOps | GitHub Actions, YAML, workflow triggers, path filtering, deployment concurrency, automated S3 and Lambda deployments, CloudFront invalidation, pipeline recovery |
| Cloud Cost Management | AWS Budgets, billing analysis, on-demand resource utilization, log retention management, monitoring cost optimization |

## Project Status

**Complete — 14 of 14 implementation phases completed.**

**Initial Release:** v1.0.0  
**Completion Date:** December 19, 2026

The AWS Cloud Resume Challenge has been completed as an end-to-end cloud infrastructure, automation, security, and operational monitoring portfolio project.

All planned application infrastructure, security controls, automated testing, CI/CD pipelines, and monitoring resources have been implemented.

The final project review included application functionality testing, infrastructure drift detection, deployment integrity verification, security configuration review, operational validation, repository auditing, and comprehensive technical documentation.

### Final Implementation Summary

| Component | Result |
|---|---:|
| Implementation phases completed | 14 |
| Terraform-managed resources | 50 |
| Existing resources imported into Terraform | 28 |
| Terraform data sources | 2 |
| Terraform outputs | 16 |
| Terraform configuration files | 21 |
| Automated GitHub Actions workflows | 4 |
| GitHub OIDC deployment roles | 2 |
| Automated Python unit tests | 6 |
| CloudWatch alarms | 7 |
| Monitoring dashboard widgets | 8 |
| Saved Logs Insights queries | 5 |
| SNS notification topics | 1 |
| Technical documentation files, including README | 24 |
| Documented troubleshooting scenarios | 15 |
| Final Terraform execution plan | No changes |

The project remains publicly accessible and serves as a demonstration of practical cloud computing, Infrastructure as Code, DevOps, cloud security, and operational troubleshooting skills.

### Future Enhancements

- Secure remote Terraform state management.
- Automated infrastructure planning and approval workflows.
- Continuous dependency vulnerability scanning.
- Immutable GitHub Actions dependency pinning.
- Automated application rollback capabilities.
- Expanded integration and end-to-end testing.
- Additional API abuse prevention controls.
- Enhanced visitor analytics.
- Expanded operational incident response procedures.

These enhancements are outside the completed implementation scope and represent opportunities for continued development and production-oriented hardening.

**Live Application:** [asherwiswell.com](https://asherwiswell.com)