# Phase 13 — CloudWatch Monitoring and Alarms

## Overview

This phase implements a centralized monitoring, alerting, and troubleshooting solution for the AWS Cloud Resume Challenge application.

Amazon CloudWatch is used to monitor application health, backend performance, database activity, and operational errors. Amazon Simple Notification Service (SNS) provides automated email notifications when CloudWatch alarms change state.

All newly provisioned monitoring resources are managed through Terraform Infrastructure as Code.

## Objectives

- Implement centralized application monitoring.
- Configure automated operational alerts.
- Monitor Lambda execution errors, throttling, and duration.
- Monitor API Gateway server errors and response latency.
- Monitor DynamoDB write throttling and system errors.
- Create a centralized CloudWatch dashboard.
- Configure reusable CloudWatch Logs Insights queries.
- Validate alarm notifications through controlled testing.
- Maintain infrastructure consistency through Terraform.
- Minimize operational monitoring costs.

## Technologies Used

| Technology | Purpose |
|---|---|
| Amazon CloudWatch Metrics | Application and infrastructure monitoring |
| Amazon CloudWatch Alarms | Automated threshold-based alerting |
| Amazon CloudWatch Dashboards | Centralized operational visualization |
| Amazon CloudWatch Logs | Lambda execution and application logging |
| CloudWatch Logs Insights | Log analysis and troubleshooting |
| Amazon SNS | Email notification delivery |
| AWS CLI | Resource verification and controlled testing |
| Terraform | Monitoring infrastructure provisioning |
| GitHub Actions | Automated Terraform configuration validation |

## Monitoring Architecture

```mermaid
flowchart TD
    API[Amazon API Gateway]
    LAMBDA[AWS Lambda]
    DB[Amazon DynamoDB]
    METRICS[CloudWatch Metrics]
    LOGS[CloudWatch Logs]
    ALARMS[CloudWatch Alarms]
    DASHBOARD[CloudWatch Dashboard]
    INSIGHTS[CloudWatch Logs Insights]
    SNS[Amazon SNS]
    EMAIL[Email Notifications]

    API --> LAMBDA
    LAMBDA --> DB

    API --> METRICS
    LAMBDA --> METRICS
    DB --> METRICS

    LAMBDA --> LOGS
    LOGS --> INSIGHTS

    METRICS --> ALARMS
    METRICS --> DASHBOARD
    ALARMS --> DASHBOARD
    ALARMS --> SNS
    SNS --> EMAIL
```

The monitoring architecture collects native AWS service metrics and existing Lambda execution logs without requiring additional application monitoring agents.

## Existing Monitoring Configuration

Before provisioning additional resources, the existing monitoring environment was reviewed.

The baseline review included:

- Existing Lambda log groups and retention settings.
- Available Lambda, API Gateway, and DynamoDB metrics.
- Existing CloudWatch alarms and dashboards.
- Existing Amazon SNS topics.
- Terraform configuration and infrastructure consistency.

The existing Lambda log group was retained:

| Property | Configuration |
|---|---|
| Log group | `/aws/lambda/cloud-resume-visitor-counter` |
| Retention period | 30 days |
| Log group class | STANDARD |
| Management | Terraform |

## Amazon SNS Notification Configuration

A centralized SNS topic was created to provide operational notifications for all monitoring alarms.

| Property | Configuration |
|---|---|
| Topic name | `cloud-resume-monitoring-alerts` |
| Topic type | Standard |
| Display name | Cloud Resume Alerts |
| Subscription protocol | Email |
| Subscription status | Confirmed |
| Management | Terraform |

The notification email address is supplied through a sensitive Terraform input variable stored in a locally ignored `terraform.tfvars` file.

The recipient address is excluded from the public GitHub repository.

Email subscription confirmation was completed manually, as required by Amazon SNS.

### SNS Provisioning

![Terraform SNS Provisioning](../screenshots/monitoring/terraform-sns-apply.png)

### Subscription Confirmation

![SNS Subscription Confirmation](../screenshots/monitoring/sns-subscription-confirmed.png)

### Notification Testing

A test message was published directly to the SNS topic using the AWS CLI to verify email notification delivery.

![SNS Test Notification](../screenshots/monitoring/sns-test-notification.png)

## CloudWatch Alarm Configuration

Seven standard-resolution CloudWatch metric alarms were provisioned across three AWS services.

### Alarm Thresholds

| Service | Metric | Statistic | Threshold |
|---|---|---|---|
| Lambda | Errors | Sum | >= 1 |
| Lambda | Throttles | Sum | >= 1 |
| Lambda | Duration | Maximum | >= 3,000 ms |
| API Gateway | 5xx | Sum | >= 1 |
| API Gateway | Latency | Maximum | >= 5,000 ms |
| DynamoDB | WriteThrottleEvents | Sum | >= 1 |
| DynamoDB | SystemErrors | Sum | >= 1 |

### Common Alarm Settings

| Setting | Configuration |
|---|---|
| Evaluation period | 300 seconds |
| Evaluation periods | 1 |
| Datapoints to alarm | 1 |
| Comparison operator | GreaterThanOrEqualToThreshold |
| Missing data treatment | notBreaching |
| Alarm actions | Enabled |
| ALARM notifications | Amazon SNS |
| OK notifications | Amazon SNS |

Missing metric data is treated as non-breaching to accommodate the application's intermittent traffic patterns.

The selected thresholds are initial operational thresholds appropriate for a low-traffic portfolio application and may require adjustment as application usage increases.

## Lambda Monitoring

Three alarms monitor Lambda execution health and performance.

### Execution Errors

The Lambda Errors alarm detects failed function executions.

### Invocation Throttling

The Lambda Throttles alarm detects invocations rejected because of concurrency limitations.

### Execution Duration

The Lambda Duration alarm detects executions reaching or exceeding 3,000 milliseconds.

The maximum statistic is used to identify individual slow executions that could otherwise be concealed by average execution times.

The duration threshold provides an early warning relative to the function's configured 10-second timeout.

![Terraform Lambda Alarm Provisioning](../screenshots/monitoring/terraform-lambda-alarms-apply.png)

![CloudWatch Lambda Alarms](../screenshots/monitoring/cloudwatch-lambda-alarms.png)

![Lambda Duration Alarm](../screenshots/monitoring/cloudwatch-lambda-duration-alarm.png)

## API Gateway Monitoring

Two alarms monitor the HTTP API for server-side errors and performance degradation.

### Server Errors

The API Gateway 5xx alarm detects server-side HTTP errors returned by the API.

This provides additional monitoring coverage for exceptions handled within the Lambda function that return HTTP 500 responses without necessarily incrementing the Lambda Errors metric.

### API Latency

The API Gateway Latency alarm detects responses reaching or exceeding 5,000 milliseconds.

Monitoring both API Gateway latency and Lambda duration helps distinguish backend execution delays from broader API request-processing delays.

API-level metrics are used without enabling additional detailed route-level metrics.

![API Gateway Monitoring Alarms](../screenshots/monitoring/cloudwatch-api-gateway-alarms.png)

## DynamoDB Monitoring

Two alarms monitor database write operations and internal service errors.

### Write Throttling

The WriteThrottleEvents alarm detects throttled write operations associated with the visitor counter table.

Although the DynamoDB table uses on-demand capacity, throttling remains possible because of service quotas and throughput limitations.

### System Errors

The SystemErrors alarm monitors internal DynamoDB service errors associated with the UpdateItem operation.

The operation-specific dimension reflects the database operation performed by the visitor counter Lambda function.

![Complete Backend Monitoring Alarms](../screenshots/monitoring/cloudwatch-all-backend-alarms.png)

## Centralized CloudWatch Dashboard

A centralized CloudWatch dashboard was provisioned using Terraform.

**Dashboard name:** `cloud-resume-monitoring`

The dashboard contains eight widgets:

| Widget | Monitoring Information |
|---|---|
| Application Alarm Status | State of all seven monitoring alarms |
| Lambda Invocations | Function invocation activity |
| Lambda Errors and Throttles | Execution failures and throttling |
| Lambda Duration | Average and maximum execution duration |
| API Gateway Requests | HTTP API request activity |
| API Gateway Errors | Client-side and server-side errors |
| API Gateway Latency | Average and maximum response latency |
| DynamoDB Activity and Errors | Write capacity consumption, throttling, and system errors |

The dashboard uses five-minute metric periods and a default three-hour viewing window.

Performance threshold annotations identify the configured Lambda duration and API Gateway latency alarm thresholds.

Terraform resource references are used to populate metric dimensions and alarm ARNs, reducing hardcoded configuration values.

The dashboard requires AWS authentication and is not publicly accessible.

![CloudWatch Monitoring Dashboard](../screenshots/monitoring/cloudwatch-monitoring-dashboard.png)

## CloudWatch Logs Insights

Five reusable Logs Insights queries were provisioned through Terraform.

The queries are organized under the `CloudResume/` folder and use the existing Lambda log group.

| Saved Query | Purpose |
|---|---|
| Recent Executions | Review individual Lambda execution reports |
| Application Errors | Identify potential errors, exceptions, and timeouts |
| Execution Performance | Analyze execution duration and percentile statistics |
| Slow Executions | Identify executions exceeding the duration alarm threshold |
| Memory Utilization | Analyze Lambda memory consumption and allocation |

The queries use automatically discovered Lambda log fields and do not require additional application instrumentation.

### Execution Performance Analysis

Execution performance is evaluated using:

- Invocation count.
- Average execution duration.
- Minimum execution duration.
- Maximum execution duration.
- 95th percentile execution duration.
- Average billed duration.

### Memory Utilization Analysis

Memory utilization queries compare reported memory consumption against the configured Lambda memory allocation.

These statistics provide information that may support future performance and cost optimization.

Memory utilization alone is not sufficient to determine the optimal Lambda memory allocation because allocation also affects CPU performance.

### Saved Query Verification

![CloudWatch Logs Insights Saved Queries](../screenshots/monitoring/cloudwatch-logs-insights-saved-queries.png)

### Query Execution Results

![CloudWatch Logs Insights Query Results](../screenshots/monitoring/cloudwatch-logs-insights-query-results.png)

## Controlled Alarm Testing

Controlled alarm testing was performed using the AWS CLI `set-alarm-state` command.

One representative alarm from each monitored service was tested:

| Service | Tested Alarm |
|---|---|
| Lambda | cloud-resume-lambda-errors |
| API Gateway | cloud-resume-api-gateway-5xx |
| DynamoDB | cloud-resume-dynamodb-write-throttles |

Each alarm was temporarily transitioned to the ALARM state with a reason identifying the event as a simulated monitoring test.

CloudWatch resumed normal metric evaluation and returned the alarms to their evaluated OK states.

The testing verified:

- Simulated alarm state transitions.
- CloudWatch-to-SNS notification actions.
- ALARM email notification delivery.
- Automatic alarm recovery.
- OK email notification delivery.
- CloudWatch alarm history.
- Continued availability of the live application.

### Notification Verification

![CloudWatch Alarm Test Notification](../screenshots/monitoring/cloudwatch-alarm-test-notification.png)

### Alarm History and Recovery

![CloudWatch Alarm Test History](../screenshots/monitoring/cloudwatch-alarm-test-history.png)

### Testing Limitations

The controlled tests validate the notification and alarm recovery mechanisms but do not generate actual application failures or metric threshold breaches.

Actual failure injection was intentionally avoided to prevent disruption to the live portfolio application.

Future testing could include controlled failure injection in an isolated staging environment.

## Infrastructure as Code

All newly created monitoring resources are managed through Terraform.

### Monitoring Resource Inventory

| Resource Type | Quantity |
|---|---:|
| SNS topic | 1 |
| SNS email subscription | 1 |
| Lambda metric alarms | 3 |
| API Gateway metric alarms | 2 |
| DynamoDB metric alarms | 2 |
| CloudWatch dashboard | 1 |
| Logs Insights query definitions | 5 |
| **Total new resources** | **15** |

### Terraform Configuration Files

```text
terraform/
├── cloudwatch.tf
├── sns.tf
├── alarms.tf
├── dashboard.tf
├── logs_insights.tf
├── variables.tf
└── outputs.tf
```

The existing CloudWatch log group remains managed through `cloudwatch.tf`.

### Terraform Outputs

Three additional outputs were introduced:

| Output | Purpose |
|---|---|
| monitoring_sns_topic_arn | Monitoring SNS topic ARN |
| cloudwatch_dashboard_name | Monitoring dashboard name |
| cloudwatch_dashboard_url | Authenticated AWS console dashboard URL |

### Final Terraform Inventory

| Configuration | Quantity |
|---|---:|
| Previously imported resources | 28 |
| Phase 12 CI/CD resources | 7 |
| Phase 13 monitoring resources | 15 |
| Total managed resources | 50 |
| Data sources | 2 |
| Outputs | 16 |

## Security Considerations

The monitoring implementation incorporates the following security practices:

- Sensitive notification email address supplied through a Terraform variable.
- Local Terraform variable files excluded from version control.
- Terraform state and saved execution plans excluded from Git.
- SNS topic access policy reviewed for unintended publishing permissions.
- Alarm notification actions restricted to the intended monitoring topic.
- AWS authentication required to access monitoring dashboards.
- Existing 30-day Lambda log retention maintained.
- Sensitive notification links and personal information removed from public screenshots.
- Existing GitHub Actions Terraform validation workflow used to validate monitoring configuration changes.

Sensitive Terraform variable values may remain present in local Terraform state despite being concealed from normal Terraform output.

Local state files must therefore be protected independently of Git exclusion.

## Cost Management

The monitoring architecture was designed to minimize additional operational costs.

Cost management considerations include:

- Seven standard-resolution CloudWatch metric alarms.
- One centralized monitoring dashboard.
- Native AWS service metrics instead of unnecessary custom metrics.
- Existing Lambda log group and 30-day retention.
- On-demand execution of saved Logs Insights queries.
- No automatically refreshing Logs Insights dashboard widgets.
- No additional detailed API Gateway route-level metrics.
- A single shared SNS topic.
- Existing AWS monthly budget notifications.

AWS billing and applicable free usage allowances were reviewed as part of final monitoring validation.

Actual charges depend on AWS pricing, account eligibility, resource usage, and other services consuming applicable allowances.

AWS budget notifications do not establish a hard spending limit.

## Final Infrastructure Validation

The monitoring infrastructure was validated using:

```bash
terraform fmt -check -recursive
terraform validate
terraform plan -detailed-exitcode
```

The final Terraform plan reported no proposed infrastructure changes.

The monitoring resource inventory, alarm actions, notification subscription, existing log retention, application functionality, and GitHub Actions workflow status were also reviewed.

![Final Terraform Monitoring Validation](../screenshots/monitoring/terraform-monitoring-final-validation.png)

## Operational Limitations and Future Improvements

| Current Implementation | Potential Improvement |
|---|---|
| Missing metric data treated as non-breaching | Synthetic availability monitoring |
| Initial static alarm thresholds | Threshold tuning using historical data |
| Simulated alarm state testing | Failure injection in a staging environment |
| Plain-text application logging | Structured JSON application logging |
| Lambda execution logs | API Gateway access logging |
| Email notifications | Incident management integration |
| Local Terraform state | Secure remote state management |
| SNS without topic-level server-side encryption | KMS-based SNS encryption |
| Manual Terraform deployment | Controlled infrastructure deployment pipeline |
| Monthly budget notifications | Additional cost anomaly detection |

An OK alarm state does not independently prove application availability, particularly when missing metric data is treated as non-breaching.

Application availability and monitoring configuration are therefore verified separately.

## Skills Demonstrated

- Cloud infrastructure monitoring and observability.
- CloudWatch metric analysis.
- Threshold-based alarm configuration.
- Application performance monitoring.
- Serverless application troubleshooting.
- Amazon SNS notification configuration.
- CloudWatch dashboard development.
- Logs Insights query development.
- Statistical and percentile-based performance analysis.
- Lambda resource utilization analysis.
- Controlled operational testing.
- Alarm history and incident investigation.
- Infrastructure as Code using Terraform.
- Automated infrastructure configuration validation.
- Cloud cost management.
- Monitoring security and sensitive data protection.
- Operational documentation.

## Final Monitoring Review

A final operational and infrastructure review was performed
following monitoring implementation, controlled alarm testing,
and documentation development.

The review verified:

- Seven operational CloudWatch metric alarms.
- Confirmed SNS email subscription.
- Successful alarm and recovery notification delivery.
- Centralized CloudWatch dashboard functionality.
- Five reusable Logs Insights query definitions.
- Existing 30-day Lambda log retention.
- Successful Terraform formatting and configuration validation.
- No unintended Terraform infrastructure changes.
- Successful Python unit testing.
- Successful GitHub Actions workflow execution.
- Continued functionality of the live website and visitor counter.
- Protection of sensitive local Terraform files.
- Review of AWS billing and monitoring costs.

The final review confirmed that the monitoring infrastructure
operates successfully within the documented implementation
scope and operational limitations.


## Outcome

Phase 13 establishes a centralized monitoring and alerting solution for the AWS Cloud Resume Challenge application.

The implementation provides visibility into Lambda execution health, API Gateway performance, DynamoDB activity, and operational errors.

Automated notifications, reusable troubleshooting queries, centralized dashboards, and Terraform-managed monitoring resources demonstrate practical cloud operations and infrastructure support capabilities.

The monitoring infrastructure operates alongside the existing automated application deployment pipelines without requiring disruption to the live application.

## References

- [Amazon CloudWatch Documentation](https://docs.aws.amazon.com/cloudwatch/)
- [Amazon SNS Documentation](https://docs.aws.amazon.com/sns/)
- [CloudWatch Logs Insights](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/AnalyzingLogData.html)
- [AWS CLI Set Alarm State](https://docs.aws.amazon.com/cli/latest/reference/cloudwatch/set-alarm-state.html)
- [Amazon CloudWatch Pricing](https://aws.amazon.com/cloudwatch/pricing/)
- [Amazon SNS Pricing](https://aws.amazon.com/sns/pricing/)
- [Terraform AWS Provider](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)