# AWS Cloud Resume Challenge

![AWS](https://img.shields.io/badge/AWS-232F3E?style=for-the-badge)
![Terraform](https://img.shields.io/badge/Terraform-844FBA?style=for-the-badge&logo=terraform&logoColor=white)
![Python](https://img.shields.io/badge/Python-Backend-3776AB)
![JavaScript](https://img.shields.io/badge/JavaScript-F7DF1E?style=for-the-badge&logo=javascript&logoColor=black)
![pytest](https://img.shields.io/badge/pytest-Testing-0A9EDC)
![Status](https://img.shields.io/badge/Status-In%20Development-blue)

## Project Overview

A secure, serverless résumé website built on Amazon Web Services (AWS), incorporating cloud infrastructure, networking, identity and access management, serverless computing, automated testing, and Infrastructure as Code (IaC).

This project is based on the Cloud Resume Challenge created by Forrest Brazeal and demonstrates practical cloud computing skills through the design, deployment, security, troubleshooting, and management of a live cloud application.

This project is part of my professional cloud computing portfolio and complements my Bachelor of Science in Cloud Computing studies at Western Governors University.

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

    U -. DNS Resolution .-> DNS
    DNS -. Alias Records .-> CF
    U -->|HTTPS| CF
    ACM -. TLS Certificate .-> CF
    CF -->|Signed OAC Requests| S3
    U -->|HTTPS POST - Visitor Counter| API
    API -->|Lambda Invocation| L
    L -->|Atomic Counter Update| DB
    IAM -. Execution Role and Permissions .-> L
    L -->|Execution Logs| CW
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
| Amazon CloudWatch | Application logging and log retention | Implemented |
| Python and Boto3 | Backend development and AWS integration | Implemented |
| pytest, Moto, pytest-cov | Automated testing and code coverage | Implemented |
| Terraform | Infrastructure as Code | Implemented |
| Git and GitHub | Source control and documentation | Implemented |
| GitHub Actions | CI/CD automation | Planned |
| CloudWatch Alarms | Infrastructure and application monitoring | Planned |

## Infrastructure as Code

The existing AWS infrastructure was transitioned from manual provisioning to Terraform management using an incremental resource adoption strategy.

Rather than recreating deployed infrastructure, existing resources were discovered using the AWS CLI, represented in Terraform configuration files, and imported into Terraform state.

Execution plans were reviewed before applying changes to minimize the risk of unintended infrastructure modifications.

| Infrastructure Metric | Result |
|---|---:|
| Terraform-managed resources | 28 |
| Terraform data sources | 2 |
| Terraform outputs | 11 |
| Existing resources destroyed during migration | 0 |
| Final configuration validation | Successful |
| Final infrastructure plan | No changes |

![Terraform Final Validation](screenshots/terraform/validation/terraform-final-no-changes.png)

Terraform configurations are organized by AWS service and use implicit resource dependencies, reusable references, lifecycle protection for selected critical resources, and provider dependency management.

Terraform currently uses local state. State files, saved execution plans, credentials, and generated deployment packages are excluded from version control.

The external domain registration, CloudFront pricing subscription, associated WAF configuration, frontend website objects, and live DynamoDB counter data remain outside the current Terraform management scope.

**Detailed documentation:** [Terraform Infrastructure as Code](docs/11-terraform.md)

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

## Project Structure

```text
aws-cloud-resume-challenge/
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
│   └── outputs.tf
├── tests/
│   └── test_lambda_function.py
├── docs/
│   └── terraform/
├── screenshots/
│   └── terraform/
├── .gitignore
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
| 12 | GitHub Actions CI/CD | Planned |
| 13 | CloudWatch Monitoring and Alarms | Planned |
| 14 | Final Documentation and Project Review | Planned |

## Skills Demonstrated

| Category | Technical Skills |
|---|---|
| Cloud Infrastructure | AWS resource provisioning, serverless architecture, CDN configuration, cloud cost management |
| Networking | DNS, HTTPS, TLS certificates, DNS delegation, HTTP troubleshooting |
| Cloud Security | IAM policies, trust relationships, least privilege, encryption, resource-based policies |
| Infrastructure as Code | Terraform imports, state management, execution plans, dependency management, drift detection |
| Backend Development | Python, Boto3, Lambda, HTTP APIs, JSON, exception handling |
| Database Management | DynamoDB, NoSQL design, partition keys, atomic updates |
| Frontend Development | HTML, CSS, JavaScript, Fetch API, asynchronous programming |
| Testing | pytest, Moto, fixtures, assertions, code coverage, failure simulation |
| Monitoring and Troubleshooting | CloudWatch logs, AWS CLI, PowerShell, curl, browser Developer Tools |
| Development Practices | Git, GitHub, dependency management, technical documentation, controlled deployments |

## Project Status

**11 of 14 implementation phases completed.**

Upcoming improvements:

- Automated frontend and backend deployment workflows using GitHub Actions.
- Automated testing within CI/CD pipelines.
- Secure CI/CD authentication to AWS.
- CloudWatch alarms and monitoring.
- Final architecture and security review.

## References

- [Cloud Resume Challenge](https://cloudresumechallenge.dev/)
- [AWS Documentation](https://docs.aws.amazon.com/)
- [Terraform Documentation](https://developer.hashicorp.com/terraform/docs)
- [Python Documentation](https://docs.python.org/3/)
- [pytest Documentation](https://docs.pytest.org/)
- [Moto Documentation](https://docs.getmoto.org/)