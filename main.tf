terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.28.0"
    }
  }
}

# Default provider for creating new bucket (us-east-1)
provider "aws" {
  region = var.region
}

module "s3" {
  source                 = "./modules/s3"
  new_bucket_name        = var.bucket_name
  existing_bucket_name   = var.existing_bucket_name
  existing_bucket_region = var.existing_bucket_region
}

