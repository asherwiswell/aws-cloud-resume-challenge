# Phase 4 - CloudFront and HTTPS

[Back to project overview](../README.md)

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

## Architecture

Website Visitor -> HTTPS -> CloudFront -> OAC -> Private S3

## Live Website

[View Resume Website](https://dixgij5rv1nju.cloudfront.net)

## Deployment Screenshots

**CloudFront Distribution**

[View screenshot: CloudFront Distribution](../screenshots/cloudfront/cloudfront-distribution.png)

**CloudFront Origin and OAC**

[View screenshot: CloudFront Origin](../screenshots/cloudfront/cloudfront-origin.png)

**S3 Bucket Policy**

[View screenshot: CloudFront Bucket Policy](../screenshots/cloudfront/cloudfront-bucket-policy.png)

**Cache Behavior**

[View screenshot: CloudFront Cache Behavior](../screenshots/cloudfront/cloudfront-cache-behavior.png)

**Live Website**

[View screenshot: Live Website](../screenshots/cloudfront/cloudfront-live-website.png)

---

[Back to project overview](../README.md)
