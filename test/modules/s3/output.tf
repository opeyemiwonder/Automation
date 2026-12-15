output "bucket_id" {
  description = "The name/ID of the bucket"
  value       = aws_s3_bucket.remote_statefile.id
}

output "bucket_arn" {
  description = "The ARN of the bucket"
  value       = aws_s3_bucket.remote_statefile.arn
}

