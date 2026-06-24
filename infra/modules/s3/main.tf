 resource "aws_s3_bucket" "my_bucket" {
    bucket = var.bucket_name
  }

  resource "aws_s3_bucket_versioning" "version" {
    bucket = aws_s3_bucket.my_bucket.id
    versioning_configuration {
      status = "Enabled"
    }
  }

