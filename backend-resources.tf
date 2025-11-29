# Create S3 Bucket for Terraform State
resource "aws_s3_bucket" "tf_state" {
  bucket = "my-terraform-state-bucket-zari" # Must be globally unique

  tags = merge(local.common_tags, {
    Name = "${local.name_prefix}-tfstate"
  })
}

# Enable versioning using separate resource
resource "aws_s3_bucket_versioning" "tf_state_versioning" {
  bucket = aws_s3_bucket.tf_state.id

  versioning_configuration {
    status = "Enabled"
  }
}

# Apply server-side encryption using separate resource
resource "aws_s3_bucket_server_side_encryption_configuration" "tf_state_encryption" {
  bucket = aws_s3_bucket.tf_state.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

# Create DynamoDB Table for Terraform Locking
resource "aws_dynamodb_table" "locks" {
  name         = "terraform-lock"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }

  tags = merge(local.common_tags, {
    Name = "${local.name_prefix}-locks"
  })
}
