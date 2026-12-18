
# Get the current AWS account ID for a unique bucket name
data "aws_caller_identity" "current" {}

# Customer-managed KMS key for encrypting security logs
resource "aws_kms_key" "security_logs" {
  description             = "KMS key for Secure Serverless security logs"
  enable_key_rotation     = true
  deletion_window_in_days = 7

  tags = {
    Name        = "Security Logs Encryption Key"
    Project     = var.project_name
    Environment = var.environment
  }
}

# Create an alias for the KMS key
resource "aws_kms_alias" "security_logs" {
  name          = "alias/${var.project_name}-${var.environment}-security-logs"
  target_key_id = aws_kms_key.security_logs.key_id
}

# Security logs bucket
resource "aws_s3_bucket" "security_logs" {
  bucket = "${var.project_name}-${var.environment}-${data.aws_caller_identity.current.account_id}-security-logs"

  tags = {
    Name        = "Security Logs"
    Project     = var.project_name
    Environment = var.environment
  }
}

# Block all public access
resource "aws_s3_bucket_public_access_block" "security_logs" {
  bucket = aws_s3_bucket.security_logs.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# Encrypt bucket data using the customer-managed KMS key
resource "aws_s3_bucket_server_side_encryption_configuration" "security_logs" {
  bucket = aws_s3_bucket.security_logs.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm     = "aws:kms"
      kms_master_key_id = aws_kms_key.security_logs.arn
    }

    bucket_key_enabled = true
  }
}

# Enable versioning
resource "aws_s3_bucket_versioning" "security_logs" {
  bucket = aws_s3_bucket.security_logs.id

  versioning_configuration {
    status = "Enabled"
  }
}

# Enforce bucket ownership
resource "aws_s3_bucket_ownership_controls" "security_logs" {
  bucket = aws_s3_bucket.security_logs.id

  rule {
    object_ownership = "BucketOwnerEnforced"
  }
}

# Automatically expire old logs and noncurrent versions
resource "aws_s3_bucket_lifecycle_configuration" "security_logs" {
  bucket = aws_s3_bucket.security_logs.id

  rule {
    id     = "expire-old-security-logs"
    status = "Enabled"

    filter {}

    expiration {
      days = 30
    }

    noncurrent_version_expiration {
      noncurrent_days = 30
    }
  }
}
