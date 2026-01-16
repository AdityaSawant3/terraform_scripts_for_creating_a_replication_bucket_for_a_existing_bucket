resource "aws_s3_bucket_replication_configuration" "replication" {
  provider = aws.source_region
  bucket   = data.aws_s3_bucket.existing_bucket.id
  role     = aws_iam_role.replication_role.arn

  depends_on = [
    aws_s3_bucket_versioning.bucket_versioning
  ]

  rule {
    id     = "replicate-all"
    status = "Enabled"

    destination {
      bucket        = aws_s3_bucket.my_bucket.arn
      storage_class = "STANDARD"
    }

    filter {
      prefix = "" # replicate all objects
    }

    delete_marker_replication {
      status = "Enabled"
    }
  }
}



resource "aws_iam_role" "replication_role" {
  name = var.role_name

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "s3.amazonaws.com"
        }
      }
    ]
  })

  tags = {
    tag-key = var.role_name
  }
}

resource "aws_iam_role_policy" "s3_replication_policy" {
  name = var.policy_name
  role = aws_iam_role.replication_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = [
          "s3:GetObjectVersion",
          "s3:GetObjectVersionAcl",
          "s3:GetObjectVersionTagging",
          "s3:GetBucket",
          "s3:ListBucket",
          "s3:ListBucketVersions",
          "s3:ListAllMyBuckets"
        ]
        Effect   = "Allow"
        Resource = [
          "${data.aws_s3_bucket.existing_bucket.arn}",
          "${data.aws_s3_bucket.existing_bucket.arn}/*"
        ]
      },
      {
        Action = [
          "s3:ReplicateObject",
          "s3:ReplicateDelete",
          "s3:ReplicateTags"
        ]
        Effect   = "Allow"
        Resource = [
          "${aws_s3_bucket.my_bucket.arn}",
          "${aws_s3_bucket.my_bucket.arn}/*"
        ]
      }
    ]
  })
}

