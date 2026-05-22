# Copy to terraform.tfvars and fill in real values before applying.

aws_region      = "us-west-2"
vpc_id          = "vpc-0b6942e630a00538c"
corporate_cidr  = "10.0.0.0/8"      # REPLACE with your actual corporate/VPN CIDR
bastion_cidr    = "10.1.2.3/32"     # REPLACE with your actual bastion/VPN IP
tf_state_bucket = "<your-tf-state-bucket>"
tf_lock_table   = "<your-tf-lock-table>"
