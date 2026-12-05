
# AWS Cloud Resume Challenge

A serverless résumé website built on Amazon Web Services
(AWS), incorporating cloud infrastructure, security,
serverless computing, Infrastructure as Code (IaC),
and CI/CD automation.

## Project Overview

This project is based on the Cloud Resume Challenge
created by Forrest Brazeal. The goal is to demonstrate
hands-on cloud computing skills by building, securing,
deploying, and automating a cloud-hosted résumé website.

This project is part of my professional cloud computing
portfolio and complements my Bachelor of Science in
Cloud Computing studies at Western Governors University.

## Project Objectives

- Design and deploy a secure cloud-hosted website.
- Implement serverless backend infrastructure.
- Develop a REST API and dynamic visitor counter.
- Apply AWS security best practices.
- Automate infrastructure deployment using Terraform.
- Implement CI/CD pipelines using GitHub Actions.
- Configure monitoring and logging using CloudWatch.

## Technologies

| Technology | Purpose | Status |
|---|---|---|
| HTML | Website structure | Implemented |
| CSS | Website styling | Implemented |
| JavaScript | Frontend API integration | Implemented |
| Amazon S3 | Website file storage | Implemented |
| Amazon CloudFront | Content delivery | Implemented |
| Amazon Route 53 | DNS management | Implemented |
| AWS Certificate Manager | HTTPS certificate | Implemented |
| Amazon DynamoDB | Visitor count storage | Implemented |
| AWS Lambda | Serverless backend | Implemented |
| Amazon API Gateway | HTTP API and Lambda integration | Implemented |
| AWS IAM | Access management | Implemented |
| Amazon CloudWatch | Monitoring and logging | In Progress |
| Python | Backend development | Implemented |
| Boto3 | AWS SDK for Python | Implemented |
| Terraform | Infrastructure as Code | Planned |
| GitHub Actions | CI/CD automation | Planned |
| pytest | Automated Python testing | Implemented |
| Moto | AWS service mocking | Implemented |
| pytest-cov | Python code coverage analysis | Implemented |


## Project Structure

    aws-cloud-resume-challenge/
    ├── frontend/
    │   ├── index.html
    │   ├── styles.css
    │   └── script.js
    ├── backend/
    │   ├── __init__.py
    │   └── lambda_function.py
    ├── terraform/
    ├── tests/
    │   └── test_lambda_function.py
    ├── screenshots/
    ├── docs/
    ├── .gitignore
    ├── requirements-dev.txt
    └── README.md


## Local Testing

The backend includes automated Python tests using pytest
and Moto. AWS services are mocked locally, so no AWS
credentials or deployed infrastructure are required.

### Setup

Create and activate a Python virtual environment.

Install the testing dependencies:

    python -m pip install -r requirements-dev.txt

Run the automated tests:

    python -m pytest -v

Generate a code coverage report:

    python -m pytest --cov=backend --cov-report=term-missing

The tests validate successful execution, visitor counter
increments, JSON response formatting, and database
exception handling.



## Implementation

### Phase 1 - Project Setup

- Created a public GitHub repository for source control
  and project documentation.
- Configured the local development environment using
  Visual Studio Code and Git.
- Established an organized project directory structure.
- Configured an AWS budget to monitor cloud spending.
- Added a Terraform .gitignore file to prevent sensitive
  and unnecessary files from being committed.

### Phase 2 - Frontend Development

- Developed a professional résumé website using HTML,
  CSS, and JavaScript.
- Implemented responsive styling for desktop and
  mobile devices.
- Added professional experience, education,
  certifications, technical skills, and cloud projects.
- Added links to GitHub and LinkedIn profiles.
- Created a placeholder for the serverless visitor counter.
- Tested website functionality locally before deployment.

### Phase 3 - Amazon S3 Deployment

- Created a private S3 bucket in the us-east-1 region.
- Uploaded HTML, CSS, and JavaScript website files.
- Enabled S3 bucket versioning.
- Configured server-side encryption using SSE-S3.
- Enabled Block Public Access to prevent unauthorized
  public access.
- Verified that direct anonymous access to website
  objects is denied.

The S3 bucket will serve as a private origin for
Amazon CloudFront using Origin Access Control (OAC).
Static website hosting remains disabled.

#### Deployment Screenshots

**S3 Bucket Objects**

![S3 Bucket Objects](screenshots/s3-bucket-objects.png)

**S3 Bucket Permissions**

![S3 Bucket Permissions](screenshots/s3-bucket-permissions.png)

**S3 Bucket Versioning**

![S3 Bucket Versioning](screenshots/s3-bucket-versioning.png)

**Direct Access Denied**

![S3 Access Denied](screenshots/s3-access-denied.png)

### Phase 4 - CloudFront and HTTPS

- Created an Amazon CloudFront distribution to deliver
  website content through a global content delivery network.
- Configured Amazon S3 as a private origin.
- Implemented Origin Access Control (OAC) to authenticate
  CloudFront requests to S3.
- Configured a least-privilege S3 bucket policy.
- Enforced HTTPS by redirecting HTTP requests.
- Configured index.html as the default root object.
- Verified that the website is publicly accessible through
  CloudFront while direct S3 access remains restricted.

#### Architecture

Website Visitor -> HTTPS -> CloudFront -> OAC -> Private S3

#### Live Website

[View Resume Website](https://dixgij5rv1nju.cloudfront.net)

#### Deployment Screenshots

**CloudFront Distribution**

![CloudFront Distribution](screenshots/cloudfront-distribution.png)

**CloudFront Origin and OAC**

![CloudFront Origin](screenshots/cloudfront-origin.png)

**S3 Bucket Policy**

![CloudFront Bucket Policy](screenshots/cloudfront-bucket-policy.png)

**Cache Behavior**

![CloudFront Cache Behavior](screenshots/cloudfront-cache-behavior.png)

**Live Website**

![Live Website](screenshots/cloudfront-live-website.png)

### Phase 5 - Custom Domain, Route 53 and ACM

- Registered a custom domain through Spaceship.com.
- Created a public hosted zone in Amazon Route 53.
- Requested a public TLS certificate using AWS
  Certificate Manager in the us-east-1 region.
- Configured custom name servers at the external
  domain registrar to delegate DNS management to AWS.
- Validated domain ownership using DNS validation.
- Configured CloudFront alternate domain names.
- Associated the ACM certificate with CloudFront.
- Configured Route 53 A and AAAA alias records.
- Verified DNS resolution using nslookup.
- Verified HTTP-to-HTTPS redirection using curl.
- Attached the Route 53 hosted zone to the CloudFront
  Free pricing plan to minimize operational costs.

#### Deployment Screenshots

**Route 53 Hosted Zone**

![Route 53 Hosted Zone](screenshots/route53-hosted-zone.png)

**ACM Certificate**

![ACM Certificate](screenshots/acm-certificate.png)

**CloudFront Custom Domain**

![CloudFront Custom Domain](screenshots/cloudfront-custom-domain.png)

**Live Website**

![Custom Domain Website](screenshots/custom-domain-website.png)

**DNS Resolution Test**

![DNS Lookup](screenshots/dns-lookup-test.png)

**HTTPS Redirection Test**

![HTTPS Redirect](screenshots/https-redirect-test.png)


### Phase 6 - Amazon DynamoDB

- Created a DynamoDB NoSQL table in the us-east-1 region.
- Configured a String partition key named id.
- Selected on-demand capacity to accommodate unpredictable website traffic.
- Initialized a visitor counter item with a numeric value of zero.
- Verified item retrieval using a partition key query.
- Verified encryption at rest and IAM-controlled access.
- Prepared the database for integration with AWS Lambda.

#### Deployment Screenshots

**DynamoDB Table**

![DynamoDB Table](screenshots/dynamodb-table.png)

**Capacity Configuration**

![DynamoDB Capacity](screenshots/dynamodb-capacity.png)

**Visitor Counter Item**

![DynamoDB Item](screenshots/dynamodb-item.png)

**DynamoDB Query**

![DynamoDB Query](screenshots/dynamodb-query.png)


### Phase 7 - AWS Lambda and Python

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

#### Deployment Screenshots

**IAM Policy**

![IAM Policy](screenshots/iam-dynamodb-policy.png)

**Lambda Execution Role**

![Lambda Role](screenshots/iam-lambda-role.png)

**Lambda Function**

![Lambda Function](screenshots/lambda-function.png)

**Environment Variables**

![Environment Variables](screenshots/lambda-environment-variables.png)

**Successful Lambda Test**

![Lambda Test](screenshots/lambda-test-success.png)

**Updated DynamoDB Counter**

![Updated Counter](screenshots/dynamodb-updated-counter.png)

**CloudWatch Logs**

![CloudWatch Logs](screenshots/lambda-cloudwatch-logs.png)


### Phase 8 - Amazon API Gateway

- Created an HTTP API using Amazon API Gateway.
- Configured a POST route for visitor counter updates.
- Integrated API Gateway with the Python Lambda function.
- Configured the default deployment stage with automatic deployment.
- Configured CORS for the custom website domain.
- Verified Lambda resource-based invocation permissions.
- Configured API throttling to reduce excessive request rates.
- Successfully tested API requests using curl in PowerShell.
- Verified CORS preflight response headers.
- Verified persistent counter updates in DynamoDB.
- Reviewed Lambda execution logs in CloudWatch.

#### Deployment Screenshots

**API Gateway Overview**

![API Gateway](screenshots/api-gateway-overview.png)

**API Routes**

![API Routes](screenshots/api-gateway-routes.png)

**Lambda Integration**

![Lambda Integration](screenshots/api-gateway-integration.png)

**CORS Configuration**

![CORS Configuration](screenshots/api-gateway-cors.png)

**API Throttling**

![API Throttling](screenshots/api-gateway-throttling.png)

**Lambda Invocation Permissions**

![Lambda Permissions](screenshots/lambda-invoke-permission.png)

**Successful API Test**

![API Test](screenshots/api-gateway-test.png)

**CORS Preflight Test**

![CORS Test](screenshots/api-gateway-cors-test.png)


### Phase 9 - JavaScript Visitor Counter

- Integrated the frontend with Amazon API Gateway using JavaScript.
- Implemented asynchronous HTTP requests using the Fetch API.
- Configured dynamic visitor counter updates.
- Implemented JSON response parsing and validation.
- Implemented loading states and graceful error handling.
- Deployed updated frontend files to Amazon S3.
- Performed CloudFront cache invalidation.
- Verified API requests using browser Developer Tools.
- Verified end-to-end integration with Lambda and DynamoDB.
- Tested frontend behavior during simulated API failure.
- Maintained private database access through IAM-controlled backend services.

#### Deployment Screenshots

**Live Visitor Counter**

![Live Visitor Counter](screenshots/visitor-counter-live.png)

**Browser Network Request**

![Network Request](screenshots/visitor-counter-network.png)

**API Response**

![API Response](screenshots/visitor-counter-response.png)

**DynamoDB Visitor Count**

![DynamoDB Counter](screenshots/visitor-counter-dynamodb.png)

**CloudWatch Execution Logs**

![CloudWatch Logs](screenshots/visitor-counter-cloudwatch.png)

**Frontend Error Handling**

![Error Handling](screenshots/visitor-counter-error-handling.png)


### Phase 10 - Python Unit Testing

- Configured an isolated Python virtual environment.
- Installed and documented Python testing dependencies.
- Implemented automated testing using pytest.
- Mocked AWS DynamoDB services using Moto.
- Configured reusable pytest fixtures.
- Verified successful Lambda function execution.
- Tested persistent visitor counter increments.
- Validated JSON response formatting.
- Simulated database failures to verify exception handling.
- Generated Python code coverage reports.
- Prepared automated tests for future CI/CD integration.
- Executed tests without modifying production AWS resources.

#### Deployment Screenshots

**Python Virtual Environment**

![Virtual Environment](screenshots/python-virtual-environment.png)

**Successful Unit Tests**

![Pytest Results](screenshots/pytest-success.png)

**Code Coverage**

![Code Coverage](screenshots/pytest-coverage.png)

**HTML Coverage Report**

![HTML Coverage](screenshots/pytest-html-coverage.png)



## Security Considerations

### Storage and Data Protection

- S3 Block Public Access is enabled.
- Website files are encrypted at rest using SSE-S3.
- S3 bucket versioning supports recovery from accidental
  overwrites and deletions.
- DynamoDB data is encrypted at rest.

### Network and Transport Security

- CloudFront Origin Access Control (OAC) uses signed
  requests to securely access the private S3 bucket.
- S3 bucket policy restricts CloudFront read access to
  the designated distribution.
- HTTP requests are redirected to HTTPS.
- Custom domain secured using an ACM-managed TLS certificate.
- DNS validation supports automatic certificate renewal.
- Frontend communicates with the backend through an HTTPS API.

### Identity and Access Management

- Least-privilege IAM policies restrict service permissions.
- Dedicated Lambda execution role grants DynamoDB UpdateItem
  permission only on the designated table.
- Lambda obtains temporary AWS credentials through its
  IAM execution role.
- API Gateway is granted permission to invoke the
  designated Lambda function.
- No direct database access from the frontend.
- No AWS credentials stored in the repository or
  hardcoded in application source code.

### API and Application Security

- Lambda function has no public Function URL.
- CORS configured for the custom website origins.
- API throttling provides best-effort protection against
  excessive request rates.
- Public API intentionally supports unauthenticated
  visitor counter requests.
- API responses validated before updating the website.
- Backend error details recorded in CloudWatch rather
  than exposed to website visitors.

### Testing and Development Security

- Automated tests use mocked AWS services, eliminating
  the need for production AWS credentials or database access.
- Backend exception handling verified through
  simulated failures.
- Virtual environments and local environment files
  excluded from version control.
- Sensitive account information redacted from
  public documentation.


## Project Progress

- [x] Phase 1 - Project setup
- [x] Phase 2 - Frontend development
- [x] Phase 3 - Amazon S3 deployment
- [x] Phase 4 - CloudFront and HTTPS
- [x] Phase 5 - Custom domain and Route 53
- [x] Phase 6 - DynamoDB database
- [x] Phase 7 - Python Lambda function
- [x] Phase 8 - API Gateway
- [x] Phase 9 - JavaScript visitor counter
- [x] Phase 10 - Python testing
- [ ] Phase 11 - Terraform infrastructure
- [ ] Phase 12 - GitHub Actions CI/CD
- [ ] Phase 13 - CloudWatch monitoring
- [ ] Phase 14 - Final documentation


## Skills Demonstrated

### Cloud Infrastructure and Networking

- AWS cloud infrastructure provisioning and configuration
- Amazon S3 storage and versioning configuration
- CloudFront CDN configuration and cache management
- CloudFront Origin Access Control (OAC)
- HTTPS and TLS certificate configuration
- Third-party domain registrar integration
- DNS delegation and authoritative name server configuration
- DNS propagation and troubleshooting
- Cloud cost management and budget monitoring

### Cloud Security and Identity Management

- Cloud security best practices
- IAM policy and execution role configuration
- IAM trust relationships
- Resource-based access policies
- Least-privilege access management
- Temporary AWS credentials and service authentication
- Data encryption at rest and in transit
- Secure frontend and backend architecture

### Database Management

- NoSQL database provisioning and operations
- DynamoDB partition key design
- DynamoDB JSON data types
- On-demand capacity configuration
- Database queries and item management
- Atomic database operations

### Serverless and Backend Development

- Serverless application development using AWS Lambda
- Python backend programming
- AWS SDK integration using Boto3
- Environment variable configuration
- Python exception handling
- JSON serialization, parsing, and validation
- Amazon API Gateway configuration and integration
- HTTP methods and response status codes
- Cross-Origin Resource Sharing (CORS)
- API throttling and rate limiting

### Frontend Development

- HTML and CSS web development
- JavaScript asynchronous programming
- Fetch API integration
- DOM manipulation
- Frontend error handling and loading states
- Dynamic frontend and backend integration

### Testing and Quality Assurance

- Automated Python testing using pytest
- Pytest fixtures and assertions
- AWS service mocking using Moto
- Unit testing and mocked service integration testing
- Python virtual environment management
- Dependency management
- Code coverage analysis
- Exception handling and failure simulation
- Test environment isolation

### Monitoring and Troubleshooting

- Amazon CloudWatch logging and log retention
- Browser Developer Tools
- API testing using curl and PowerShell
- End-to-end cloud application troubleshooting

### Development and Documentation

- Git and GitHub version control
- Technical documentation
- CI/CD test preparation


## Project Status

Currently in development. This repository will be
updated as additional AWS services and automation
features are implemented.

## References

- [Cloud Resume Challenge](https://cloudresumechallenge.dev/)
- [AWS Documentation](https://docs.aws.amazon.com/)
- [Terraform Documentation](https://developer.hashicorp.com/terraform/docs)
