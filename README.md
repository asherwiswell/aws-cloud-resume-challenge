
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

## Project Structure

    aws-cloud-resume-challenge/
    ├── frontend/
    │   ├── index.html
    │   ├── styles.css
    │   └── script.js
    ├── backend/
    │   └── lambda_function.py
    ├── terraform/
    ├── tests/
    ├── screenshots/
    ├── docs/
    ├── .gitignore
    └── README.md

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


## Security Considerations

- S3 Block Public Access is enabled.
- Website files are encrypted at rest using SSE-S3.
- Bucket versioning provides protection against
  accidental overwrites and deletions.
- Sensitive account information is redacted from
  public documentation.
- AWS credentials are not stored in the repository.
- Least-privilege access policies will be implemented
  as additional services are deployed.
- CloudFront Origin Access Control restricts origin access.
- S3 bucket policy grants least-privilege read access
  to the designated CloudFront distribution.
- HTTP requests are redirected to HTTPS.
- CloudFront uses signed requests to access S3.
- Custom domain secured using an ACM-managed TLS certificate.
- DNS validation supports automatic certificate renewal.
- CloudFront enforces encrypted HTTPS connections.
- DynamoDB data encrypted at rest.
- Database access controlled through AWS IAM.
- No direct database access from the frontend.
- Dedicated Lambda execution role with least-privilege permissions.
- DynamoDB permissions restricted to UpdateItem on the designated table.
- No hardcoded AWS credentials in application source code.
- Lambda obtains temporary credentials through its IAM execution role.
- Backend error details recorded in CloudWatch rather than exposed to users.
- Lambda function has no public Function URL.
- Backend exposed through an HTTPS API endpoint.
- CORS configured for the custom website origins.
- API throttling configured to limit excessive request rates.
- API Gateway granted permission to invoke the designated Lambda function.
- No AWS credentials required in the frontend.
- DynamoDB access remains controlled through the Lambda execution role.
- Public API intentionally supports unauthenticated visitor counter requests.
- Frontend communicates with backend through an HTTPS API.
- No AWS credentials embedded in frontend source code.
- No direct frontend access to DynamoDB.
- API responses validated before updating the website.
- Backend error details are not displayed to website visitors.
- Public visitor counter API uses best-effort throttling.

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
- [ ] Phase 10 - Python testing
- [ ] Phase 11 - Terraform infrastructure
- [ ] Phase 12 - GitHub Actions CI/CD
- [ ] Phase 13 - CloudWatch monitoring
- [ ] Phase 14 - Final documentation

## Skills Demonstrated

- AWS cloud infrastructure
- Cloud storage configuration
- Cloud security best practices
- Frontend web development
- Git and version control
- Technical documentation
- Cloud cost management
- Content delivery network configuration
- Origin Access Control
- Resource-based IAM policies
- HTTPS configuration
- CDN caching
- Third-party domain registrar integration
- DNS delegation and authoritative name servers
- DNS propagation and troubleshooting
- NoSQL database provisioning
- DynamoDB partition key design
- DynamoDB JSON data types
- On-demand capacity configuration
- Database item creation and retrieval
- Partition key queries
- Database security and encryption
- Serverless application development
- Python backend programming
- AWS SDK integration using Boto3
- IAM policy and execution role configuration
- Least-privilege access management
- IAM trust relationships
- Environment variable configuration
- Atomic database operations
- Python exception handling
- JSON response formatting
- CloudWatch logging and troubleshooting
- Amazon API Gateway configuration
- HTTP API development
- HTTP methods and response status codes
- Serverless API integration
- Cross-Origin Resource Sharing (CORS)
- API throttling and rate limiting
- Lambda resource-based permissions
- API testing using curl and PowerShell
- End-to-end backend troubleshooting
- JavaScript asynchronous programming
- Fetch API integration
- JSON response parsing and validation
- DOM manipulation
- Frontend exception handling
- Browser Developer Tools
- End-to-end serverless application integration
- Application failure testing
- Full-stack cloud troubleshooting

## Project Status

Currently in development. This repository will be
updated as additional AWS services and automation
features are implemented.

## References

- [Cloud Resume Challenge](https://cloudresumechallenge.dev/)
- [AWS Documentation](https://docs.aws.amazon.com/)
- [Terraform Documentation](https://developer.hashicorp.com/terraform/docs)
