terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0"
    }
  }

  # Uncomment and configure for your remote state backend:
  # backend "s3" {
  #   bucket         = "<your-tfstate-bucket>"
  #   key            = "cspm-fixes/ec2-19-sg-01f25e333018346cd/terraform.tfstate"
  #   region         = "us-west-2"
  #   dynamodb_table = "<your-lock-table>"
  #   encrypt        = true
  # }
}

provider "aws" {
  region = "us-west-2"
}
