output "state_bucket_name" {
  description = "S3 bucket used by the state backend."
  value       = aws_s3_bucket.state.id
}

output "kms_key_arn" {
  description = "KMS key ARN used to encrypt Terraform state."
  value       = aws_kms_key.state.arn
}

output "budget_name" {
  description = "AWS Budget protecting the project spending limit."
  value       = aws_budgets_budget.monthly.name
}