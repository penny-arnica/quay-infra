output "database_endpoint" {
  value = aws_db_instance.main.address
}

output "database_master_secret_arn" {
  value = aws_db_instance.main.master_user_secret[0].secret_arn
}

output "invoice_exports_bucket" {
  value = aws_s3_bucket.invoice_exports.bucket
}

output "api_role_arn" {
  value = aws_iam_role.api.arn
}
