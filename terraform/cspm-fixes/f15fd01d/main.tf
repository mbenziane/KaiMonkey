###############################################################
# EC2.19 – Remove unrestricted ingress from services-sandbox-sg
# Finding: arn:aws:securityhub:us-west-2:490904504631:subscription/
#   aws-foundational-security-best-practices/v/1.0.0/EC2.19/finding/
#   5017dc45-c317-4694-8dc4-f0eff15fd01d
###############################################################

terraform {
  required_version = ">= 1.3.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0"
    }
  }

  backend "s3" {
    bucket         = var.tf_state_bucket
    key            = "cspm-fixes/ec2-19-sg-022b546a30073cf66/terraform.tfstate"
    region         = "us-west-2"
    dynamodb_table = var.tf_lock_table
    encrypt        = true
  }
}

provider "aws" {
  region = var.aws_region
}

###############################################################
# Import the existing security group so Terraform owns it.
# Run once:  terraform import aws_security_group.services_sandbox sg-022b546a30073cf66
###############################################################
resource "aws_security_group" "services_sandbox" {
  name        = "services-sandbox-sg"
  description = "Services security group"
  vpc_id      = var.vpc_id

  tags = {
    Name        = "services-sandbox-sg"
    app         = "services"
    owner       = "operations"
    environment = "sandbox"
    terraformed = "true"
  }
}

###############################################################
# INGRESS — replace the 0.0.0.0/0 catch-all with explicit,
# least-privilege rules.  Add / remove blocks to match your
# actual traffic sources.
###############################################################

# Allow HTTPS (443) from a known corporate/VPN CIDR only.
resource "aws_vpc_security_group_ingress_rule" "allow_https_corp" {
  security_group_id = aws_security_group.services_sandbox.id
  description       = "HTTPS from corporate network"
  ip_protocol       = "tcp"
  from_port         = 443
  to_port           = 443
  cidr_ipv4         = var.corporate_cidr

  tags = {
    Name        = "allow-https-corp"
    app         = "services"
    environment = "sandbox"
  }
}

# Allow SSH (22) from a bastion/VPN CIDR only — NOT 0.0.0.0/0.
# Remove this block entirely if SSH is not required.
resource "aws_vpc_security_group_ingress_rule" "allow_ssh_bastion" {
  security_group_id = aws_security_group.services_sandbox.id
  description       = "SSH from bastion/VPN only"
  ip_protocol       = "tcp"
  from_port         = 22
  to_port           = 22
  cidr_ipv4         = var.bastion_cidr

  tags = {
    Name        = "allow-ssh-bastion"
    app         = "services"
    environment = "sandbox"
  }
}

###############################################################
# EGRESS — keep unrestricted outbound (standard AWS default).
###############################################################
resource "aws_vpc_security_group_egress_rule" "allow_all_egress" {
  security_group_id = aws_security_group.services_sandbox.id
  description       = "Allow all outbound traffic"
  ip_protocol       = "-1"
  cidr_ipv4         = "0.0.0.0/0"

  tags = {
    Name        = "allow-all-egress"
    app         = "services"
    environment = "sandbox"
  }
}
