# Remediation: S3.2 — Block public read access on threat-designer-public-assets-490904504631-lw9c6z
# Finding: arn:aws:securityhub:us-west-2:490904504631:subscription/aws-foundational-security-best-practices/v/1.0.0/S3.2/finding/4342bdcb-ef7f-4368-8050-ee5cba7c0182

resource "aws_s3_bucket_public_access_block" "threat_designer_public_assets" {
  bucket = var.bucket_name

  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
}
