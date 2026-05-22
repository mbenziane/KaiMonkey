# EC2.19 – Remove Unrestricted Ingress from services-sandbox-sg

## Finding
**Security Hub Finding ID:**
`arn:aws:securityhub:us-west-2:490904504631:subscription/aws-foundational-security-best-practices/v/1.0.0/EC2.19/finding/5017dc45-c317-4694-8dc4-f0eff15fd01d`

**Severity:** CRITICAL
**Control:** EC2.19 – Security groups should not allow unrestricted access to ports with high risk
**Resource:** `sg-022b546a30073cf66` (services-sandbox-sg) in `us-west-2`

## What this fixes
The security group `services-sandbox-sg` had a single catch-all ingress rule
(`IpProtocol: -1`, `0.0.0.0/0`) that exposed **all ports on all protocols** to
the public internet. This Terraform removes that rule and replaces it with
explicit, least-privilege ingress rules scoped to known CIDRs.

## How to apply

1. Import the existing SG (one-time, so Terraform does not try to recreate it):
   terraform import aws_security_group.services_sandbox sg-022b546a30073cf66

2. Copy and populate tfvars:
   cp example.tfvars terraform.tfvars
   # Edit terraform.tfvars with real CIDR values

3. Plan and apply:
   terraform init
   terraform plan -out=ec2-19.tfplan
   terraform apply ec2-19.tfplan

4. Verify in the AWS Console -> EC2 -> Security Groups -> sg-022b546a30073cf66
   that the 0.0.0.0/0 ingress rule is gone and only the explicit rules remain.

## Rollback
If the fix breaks connectivity, restore the old rule temporarily:
  aws ec2 authorize-security-group-ingress \
    --group-id sg-022b546a30073cf66 \
    --protocol -1 \
    --cidr 0.0.0.0/0
Then investigate which service needs access and add a scoped rule before
removing the catch-all again.

## Compliance
- AWS Foundational Security Best Practices v1.0.0 – EC2.19
- SOC 2 Type II – CC6.1 (Logical and Physical Access Controls)
- HIPAA – SS164.312(a)(1) (Access Control)
