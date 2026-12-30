data "aws_caller_identity" "current" {}

locals {
  state_bucket_name = "nw-aws-platform-state-${data.aws_caller_identity.current.account_id}-${var.aws_region}"
}

resource "aws_kms_key" "state" {
  description             = "Encrypts Terraform state for aws-platform-foundation"
  deletion_window_in_days = 7
  enable_key_rotation     = true

  tags = {
    Name      = "nw-aws-platform-state"
    Project   = "aws-platform-foundation"
    ManagedBy = "Terraform"
  }
}

resource "aws_kms_alias" "state" {
  name          = "alias/nw-aws-platform-state"
  target_key_id = aws_kms_key.state.key_id
}

resource "aws_s3_bucket" "state" {
  bucket        = local.state_bucket_name
  force_destroy = false

  tags = {
    Name      = local.state_bucket_name
    Project   = "aws-platform-foundation"
    ManagedBy = "Terraform"
  }
}

resource "aws_s3_bucket_versioning" "state" {
  bucket = aws_s3_bucket.state.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "state" {
  bucket = aws_s3_bucket.state.id

  rule {
    apply_server_side_encryption_by_default {
      kms_master_key_id = aws_kms_key.state.arn
      sse_algorithm     = "aws:kms"
    }

    bucket_key_enabled       = true
    blocked_encryption_types = ["SSE-C"]
  }
}

resource "aws_s3_bucket_public_access_block" "state" {
  bucket = aws_s3_bucket.state.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_ownership_controls" "state" {
  bucket = aws_s3_bucket.state.id

  rule {
    object_ownership = "BucketOwnerEnforced"
  }
}