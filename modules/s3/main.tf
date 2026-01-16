# Aliased provider for existing bucket region
provider "aws" {
  alias  = "source_region"
  region = var.existing_bucket_region
}

# Data source for existing bucket
data "aws_s3_bucket" "existing_bucket" {
  bucket   = var.existing_bucket_name
  provider = aws.source_region
}

# New bucket in default provider region (us-east-1)
resource "aws_s3_bucket" "my_bucket" {
  bucket = var.new_bucket_name

  tags = {
    Name        = var.new_bucket_name
    Environment = "Dev"
  }
}

resource "aws_s3_bucket_versioning" "bucket_versioning" {
  bucket = aws_s3_bucket.my_bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}

