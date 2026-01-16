output "existing_bucket_name" {
  description = "The name of the existing S3 bucket"
  value       = module.s3.existing_bucket_name
}

output "existing_bucket_arn" {
  description = "The ARN of the existing S3 bucket"
  value       = module.s3.existing_bucket_arn
}

output "new_bucket_name" {
  description = "The name of the new S3 bucket"
  value       = module.s3.new_bucket_name
}

output "new_bucket_arn" {
  description = "The ARN of the new S3 bucket"
  value       = module.s3.new_bucket_arn
}
