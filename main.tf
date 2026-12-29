terraform {
  required_version = ">= 1.15"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
  # edit the "bucket -" and "region-" to appropriate values
  backend "s3" {
    bucket       = "testing-gitops-01"
    key          = "actions/state"
    region       = "us-west-2"
    use_lockfile = true
    encrypt      = true
  }
}

# Configure the AWS Provider
provider "aws" {
  region = "us-west-2"
}

# Create a VPC
resource "aws_vpc" "example" {
  cidr_block = "10.0.0.0/16"

  tags = {
    "Name" = "tf-actions-vpc"
  }
}
