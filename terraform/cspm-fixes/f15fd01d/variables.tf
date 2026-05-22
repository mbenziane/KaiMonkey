variable "aws_region" {
  description = "AWS region where the security group lives."
  type        = string
  default     = "us-west-2"
}

variable "vpc_id" {
  description = "VPC ID that owns the security group (vpc-0b6942e630a00538c)."
  type        = string
  default     = "vpc-0b6942e630a00538c"
}

variable "corporate_cidr" {
  description = "CIDR block for your corporate / VPN network. Replace with the real value."
  type        = string
}

variable "bastion_cidr" {
  description = "CIDR block for the bastion host or VPN endpoint allowed SSH access. Replace with the real value."
  type        = string
}

variable "tf_state_bucket" {
  description = "S3 bucket name for Terraform remote state."
  type        = string
}

variable "tf_lock_table" {
  description = "DynamoDB table name for Terraform state locking."
  type        = string
}
