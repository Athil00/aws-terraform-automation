
# Get AWS Account ID
data "aws_caller_identity" "current" {}

# Create S3 Bucket
resource "aws_s3_bucket" "project_bucket" {
  bucket = "${var.environment}-terraform-automation-${data.aws_caller_identity.current.account_id}"

  tags = {
    Name        = "${var.environment}-project-bucket"
    Environment = var.environment
  }
}

# Enable S3 Bucket Versioning
resource "aws_s3_bucket_versioning" "project_bucket" {
  bucket = aws_s3_bucket.project_bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}

# Enable S3 Bucket Encryption
resource "aws_s3_bucket_server_side_encryption_configuration" "project_bucket" {
  bucket = aws_s3_bucket.project_bucket.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

# Block Public Access
resource "aws_s3_bucket_public_access_block" "project_bucket" {
  bucket = aws_s3_bucket.project_bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
