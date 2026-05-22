variable "security_group_id" {
  description = "ID of the security group to remediate (sg-01f25e333018346cd)"
  type        = string
  default     = "sg-01f25e333018346cd"
}

variable "vpc_id" {
  description = "VPC ID that owns the security group (vpc-0b6942e630a00538c)"
  type        = string
  default     = "vpc-0b6942e630a00538c"
}

variable "vpc_cidr" {
  description = "CIDR block of the VPC — used to scope any legitimate ingress rules"
  type        = string
  # Set this in terraform.tfvars or via TF_VAR_vpc_cidr
}
