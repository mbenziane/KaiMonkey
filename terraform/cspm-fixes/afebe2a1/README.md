# EC2.19 Remediation — services-qa-sg (sg-01f25e333018346cd)

## Finding
Security Hub CRITICAL finding `EC2.19` — Security group `services-qa-sg`
(`sg-01f25e333018346cd`) in `vpc-0b6942e630a00538c` (us-west-2, account
`490904504631`) has an ingress rule allowing **all traffic (`IpProtocol: -1`)
from `0.0.0.0/0`**, exposing every high-risk port enumerated in EC2.19
(SSH/22, RDP/3389, MySQL/3306, PostgreSQL/5432, MSSQL/1433, Elasticsearch/
9200-9300, SMTP/25, SMB/445, and 18 others).

## What this fix does
- Removes the wildcard all-traffic ingress rule.
- Preserves unrestricted egress (tighten separately if required).
- Leaves a commented template for adding back only the specific ports
  and CIDRs your workload legitimately needs.

## Pre-apply steps
1. Confirm no production workload depends on the wildcard ingress rule:
   ```
   aws ec2 describe-network-interfaces \
     --filters Name=group-id,Values=sg-01f25e333018346cd \
     --query 'NetworkInterfaces[*].{Id:NetworkInterfaceId,Desc:Description,PrivateIp:PrivateIpAddress}'
   ```
2. Set `vpc_cidr` in `terraform.tfvars` (or via `TF_VAR_vpc_cidr`).
3. Import the existing security group into Terraform state:
   ```
   terraform import aws_security_group.services_qa sg-01f25e333018346cd
   ```

## Apply
```
terraform init
terraform plan   # review — should show removal of the 0.0.0.0/0 ingress rule
terraform apply
```

## Rollback
If a workload breaks, restore the rule temporarily via CLI:
```
aws ec2 authorize-security-group-ingress \
  --group-id sg-01f25e333018346cd \
  --ip-permissions '[{"IpProtocol":"-1","IpRanges":[{"CidrIp":"0.0.0.0/0"}]}]'
```
Then add a targeted ingress rule in `main.tf` before re-applying.
