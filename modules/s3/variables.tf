variable "new_bucket_name" {
  type = string
}

variable "existing_bucket_name" {
  type = string
}

variable "existing_bucket_region" {
  type = string
}

variable "role_name" {
  type = string
  default = "s3-replication-role" 
}

variable "policy_name" {
  type = string
  default = "s3-replication-policy" 
}
