output "log_bucket_name" { value = aws_s3_bucket.logs.bucket }
output "kms_key_arn" { value = aws_kms_key.logs.arn }
