# S3.2 Remediation — Block Public Read Access

## Finding
- **Control:** S3.2 — S3 general purpose buckets should block public read access
- **Severity:** CRITICAL
- **Bucket:** `threat-designer-public-assets-490904504631-lw9c6z`
- **Account:** 490904504631 (us-west-2)
- **Finding ID:** `arn:aws:securityhub:us-west-2:490904504631:subscription/aws-foundational-security-best-practices/v/1.0.0/S3.2/finding/4342bdcb-ef7f-4368-8050-ee5cba7c0182`

## What this fixes
All four S3 Block Public Access settings were disabled (`false`) and the bucket policy was evaluated as public (`IsPublic: true`). This Terraform applies `aws_s3_bucket_public_access_block` with all four flags set to `true`, which:
1. Blocks any new public ACLs from being set.
2. Ignores any existing public ACLs.
3. Blocks any new bucket policies that grant public access.
4. Restricts public access even if a public policy already exists.

> **Note:** If this bucket intentionally serves public static assets (e.g. via CloudFront), you must either (a) keep Block Public Access enabled and serve via a CloudFront OAC/OAI instead, or (b) scope the bucket policy to the CloudFront distribution principal only. Do NOT leave all four flags disabled.

## Apply
```bash
terraform init
terraform plan -var="bucket_name=threat-designer-public-assets-490904504631-lw9c6z"
terraform apply -var="bucket_name=threat-designer-public-assets-490904504631-lw9c6z"
```

## Rollback
```bash
git revert <merge-commit-sha>
terraform apply
```
