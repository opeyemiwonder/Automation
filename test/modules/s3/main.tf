#Create S3 Bucket
resource "aws_s3_bucket" "remote_statefile" {
  bucket = var.bucket_name
  tags = {
    Name = "remote state file"
  }
}

# 2. Block all public access
resource "aws_s3_bucket_public_access_block" "remote_statefile" {
  bucket = aws_s3_bucket.remote_statefile.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# 3. Enable Bucket Versioning
resource "aws_s3_bucket_versioning" "remote_statefile" {
  bucket = aws_s3_bucket.remote_statefile.id

  versioning_configuration {
    status = var.enable_versioning ? "Enabled" : "Suspended"
  }
}

# 4. Enable Server-Side Encryption (SSE-S3)
resource "aws_s3_bucket_server_side_encryption_configuration" "remote_statefile" {
  bucket = aws_s3_bucket.remote_statefile.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

# Restrict access using IAM permissions
data "aws_iam_policy_document" "restrict_access" {
  # 1. Deny anyone not in the allowed_principal_arns list
  statement {
    sid    = "DenyUnauthorizedPrincipals"
    effect = "Deny"

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    actions = ["s3:*"]

    resources = [
      aws_s3_bucket.remote_statefile.arn,
      "${aws_s3_bucket.remote_statefile.arn}/*"
    ]

    condition {
      test     = "StringNotLike"
      variable = "aws:PrincipalArn"
      values   = var.allowed_principal_arns
    }
  }
  # 2. Enforce HTTPS only access
  statement {
    sid    = "DenyInsecureTransport"
    effect = "Deny"

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    actions = ["s3:*"]

    resources = [
      aws_s3_bucket.remote_statefile.arn,
      "${aws_s3_bucket.remote_statefile.arn}/*"
    ]

    condition {
      test     = "Bool"
      variable = "aws:SecureTransport"
      values   = ["false"]
    }
  }
}

resource "aws_s3_bucket_policy" "restrict_access" {
  bucket = aws_s3_bucket.remote_statefile.id
  policy = data.aws_iam_policy_document.restrict_access.json
}

# resource "aws_dynamodb_table" "terraform_lock"{
#   name = "terraform-lock"
#   billing_mode = "PAY_PER_REQUEST"
#   hash_key =  "LockID"

#   attribute {
#     name = "LockID"
#     type = "S"
#   }
# }


