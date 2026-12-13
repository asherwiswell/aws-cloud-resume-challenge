# AWS Cloud Resume Challenge

![AWS](https://img.shields.io/badge/AWS-232F3E?style=for-the-badge)
![Terraform](https://img.shields.io/badge/Terraform-844FBA?style=for-the-badge&logo=terraform&logoColor=white)
![Python](https://img.shields.io/badge/Python-Backend-3776AB)
![JavaScript](https://img.shields.io/badge/JavaScript-F7DF1E?style=for-the-badge&logo=javascript&logoColor=black)
![pytest](https://img.shields.io/badge/pytest-Testing-0A9EDC)
![Status](https://img.shields.io/badge/Status-In%20Development-blue)

[![Python Tests](https://github.com/asherwiswell/aws-cloud-resume-challenge/actions/workflows/python-tests.yml/badge.svg?branch=main)](https://github.com/asherwiswell/aws-cloud-resume-challenge/actions/workflows/python-tests.yml)
[![Frontend Deployment](https://github.com/asherwiswell/aws-cloud-resume-challenge/actions/workflows/deploy-frontend.yml/badge.svg?branch=main)](https://github.com/asherwiswell/aws-cloud-resume-challenge/actions/workflows/deploy-frontend.yml)
[![Backend Deployment](https://github.com/asherwiswell/aws-cloud-resume-challenge/actions/workflows/deploy-backend.yml/badge.svg?branch=main)](https://github.com/asherwiswell/aws-cloud-resume-challenge/actions/workflows/deploy-backend.yml)
[![Terraform Validation](https://github.com/asherwiswell/aws-cloud-resume-challenge/actions/workflows/terraform-validation.yml/badge.svg?branch=main)](https://github.com/asherwiswell/aws-cloud-resume-challenge/actions/workflows/terraform-validation.yml)


## Project Overview

A secure, serverless résumé website built on Amazon Web Services (AWS), incorporating cloud infrastructure, networking, identity and access management, serverless computing, automated testing, and Infrastructure as Code (IaC).

This project is based on the Cloud Resume Challenge created by Forrest Brazeal and demonstrates practical cloud computing skills through the design, deployment, security, troubleshooting, and management of a live cloud application.

This project is part of my professional cloud computing portfolio and complements my Bachelor of Science in Cloud Computing studies at Western Governors University.

The project implements automated CI/CD pipelines using GitHub
Actions to perform Python unit testing, code coverage reporting,
frontend deployment, backend deployment, CloudFront cache
invalidation, and Terraform configuration validation.

AWS deployments authenticate through OpenID Connect (OIDC)
using temporary credentials and resource-specific IAM roles,
eliminating the need to store long-lived AWS access keys in GitHub.

The project also implements centralized cloud monitoring,
automated operational notifications, performance analysis,
and reusable troubleshooting queries using Amazon CloudWatch
and Amazon SNS.


**Live website:** [https://asherwiswell.com](https://asherwiswell.com)

![Live Resume Website](screenshots/dns/custom-domain-website.png)

## Key Accomplishments

- Designed and deployed a secure, serverless website using AWS.
- Configured private S3 storage with CloudFront Origin Access Control.
- Implemented custom DNS, TLS certificates, and HTTPS connectivity.
- Developed a Python-based serverless visitor counter using Lambda, API Gateway, and DynamoDB.
- Implemented least-privilege IAM policies and resource-based access controls.
- Developed automated Python tests using pytest and Moto.
- Migrated 28 existing AWS resources into Terraform management without destroying existing infrastructure.
- Diagnosed and resolved infrastructure configuration discrepancies and application integration issues.
- Verified infrastructure consistency through a final Terraform execution plan containing no changes.
- Provisioned seven additional Terraform-managed resources to support secure CI/CD authentication and deployment.
- Implemented four GitHub Actions workflows for automated testing, frontend and backend deployment, and Terraform validation.
- Configured GitHub OIDC federation with temporary AWS credentials and separate resource-specific deployment roles.
- Verified automated CloudFront cache invalidation and Lambda deployment.
- Demonstrated that failed backend tests prevent deployment and that Terraform formatting errors are detected automatically.
- Provisioned seven CloudWatch alarms across Lambda,
  API Gateway, and DynamoDB.
- Implemented automated SNS email notifications for
  alarm and recovery events.
- Created a centralized CloudWatch dashboard containing
  eight monitoring widgets.
- Developed five reusable CloudWatch Logs Insights
  troubleshooting queries.
- Validated monitoring notifications through controlled,
  non-disruptive alarm testing.
- Expanded Terraform management to 50 AWS resources.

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

![Terraform Final Validation](screenshots/monitoring/terraform-monitoring-final-validation.png)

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
│   └── 13-monitoring.md
├── screenshots/
│   ├── api-gateway/
│   ├── cicd/
│   ├── cloudfront/
│   ├── dns/
│   ├── dynamodb/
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
| 14 | Final Documentation and Project Review | Planned |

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
| Monitoring and Troubleshooting | CloudWatch Metrics, CloudWatch Logs, CloudWatch Alarms, CloudWatch Dashboards, Logs Insights, SNS notifications, performance analysis, controlled alarm testing, operational troubleshooting |
| Development Practices | Git, GitHub, cross-platform dependency management, technical documentation, controlled deployments |
| CI/CD and DevOps | GitHub Actions, YAML, workflow triggers, path filtering, deployment concurrency, automated S3 and Lambda deployments, CloudFront invalidation, pipeline recovery |
| Cloud Cost Management | AWS Budgets, billing analysis, on-demand resource utilization, log retention management, monitoring cost optimization |

## Project Status

**13 of 14 implementation phases completed.**

All planned application infrastructure, security controls,
automated testing, CI/CD pipelines, and monitoring resources
have been implemented.

The remaining phase focuses on final project review,
architecture validation, documentation refinement,
and professional portfolio presentation.

Upcoming improvements:

- Final architecture and security review.
- Comprehensive project validation.
- Final documentation and README refinement.
- Professional portfolio presentation.

## References

- [Cloud Resume Challenge](https://cloudresumechallenge.dev/)
- [AWS Documentation](https://docs.aws.amazon.com/)
- [Terraform Documentation](https://developer.hashicorp.com/terraform/docs)
- [Python Documentation](https://docs.python.org/3/)
- [pytest Documentation](https://docs.pytest.org/)
- [Moto Documentation](https://docs.getmoto.org/)
- [GitHub Actions Documentation](https://docs.github.com/en/actions)
- [Amazon CloudWatch Documentation](https://docs.aws.amazon.com/cloudwatch/)
- [Amazon SNS Documentation](https://docs.aws.amazon.com/sns/)
- [CloudWatch Logs Insights](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/AnalyzingLogData.html)
- [Amazon CloudWatch Pricing](https://aws.amazon.com/cloudwatch/pricing/)
- [Amazon SNS Pricing](https://aws.amazon.com/sns/pricing/)