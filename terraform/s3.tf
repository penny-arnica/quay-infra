resource "aws_s3_bucket" "invoice_exports" {
  bucket = "quaystone-${var.environment}-invoice-exports"
}

resource "aws_s3_bucket_ownership_controls" "invoice_exports" {
  bucket = aws_s3_bucket.invoice_exports.id

  rule {
    object_ownership = "BucketOwnerEnforced"
  }
}

resource "aws_s3_bucket_public_access_block" "invoice_exports" {
  bucket = aws_s3_bucket.invoice_exports.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_lifecycle_configuration" "invoice_exports" {
  bucket = aws_s3_bucket.invoice_exports.id

  rule {
    id     = "expire-exports"
    status = "Enabled"

    filter {
      prefix = "exports/"
    }

    expiration {
      days = 90
    }
  }
}
