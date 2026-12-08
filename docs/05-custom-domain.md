# Phase 5 - Custom Domain, Route 53 and ACM

[Back to project overview](../README.md)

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

## Deployment Screenshots

**Route 53 Hosted Zone**

[View screenshot: Route 53 Hosted Zone](../screenshots/dns/route53-hosted-zone.png)

**ACM Certificate**

[View screenshot: ACM Certificate](../screenshots/dns/acm-certificate.png)

**CloudFront Custom Domain**

[View screenshot: CloudFront Custom Domain](../screenshots/dns/cloudfront-custom-domain.png)

**Live Website**

[View screenshot: Custom Domain Website](../screenshots/dns/custom-domain-website.png)

**DNS Resolution Test**

[View screenshot: DNS Lookup](../screenshots/dns/dns-lookup-test.png)

**HTTPS Redirection Test**

[View screenshot: HTTPS Redirect](../screenshots/dns/https-redirect-test.png)

---

[Back to project overview](../README.md)
