# modules/s3/outputs.tf

output "existing_bucket_name" {
  value = data.aws_s3_bucket.existing_bucket.bucket
}

output "existing_bucket_arn" {
  value = data.aws_s3_bucket.existing_bucket.arn
}

output "new_bucket_name" {
  value = aws_s3_bucket.my_bucket.bucket
}

output "new_bucket_arn" {
  value = aws_s3_bucket.my_bucket.arn
}

