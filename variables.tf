variable "bucket_name" {
  type        = string
  description = "New bucket name"
  default     = "YOUR_NEW_BUCKET_NAME"
}

variable "existing_bucket_name" {
  type    = string
  default = "YOUR_EXISTING_BUCKET_NAME"
}

variable "region" {
  description = "Region for new bucket"
  default     = "us-east-1"
}

variable "existing_bucket_region" {
  description = "Region of existing bucket"
  default     = "ap-south-1"
}

