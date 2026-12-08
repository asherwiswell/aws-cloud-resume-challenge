# Phase 3 - Amazon S3 Deployment

[Back to project overview](../README.md)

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

## Deployment Screenshots

**S3 Bucket Objects**

[View screenshot: S3 Bucket Objects](../screenshots/s3/s3-bucket-objects.png)

**S3 Bucket Permissions**

[View screenshot: S3 Bucket Permissions](../screenshots/s3/s3-bucket-permissions.png)

**S3 Bucket Versioning**

[View screenshot: S3 Bucket Versioning](../screenshots/s3/s3-bucket-versioning.png)

**Direct Access Denied**

[View screenshot: S3 Access Denied](../screenshots/s3/s3-access-denied.png)

---

[Back to project overview](../README.md)
