output "vpc_id" { value = module.network.vpc_id }
output "private_subnets" { value = module.network.private_subnet_ids }
output "public_subnets" { value = module.network.public_subnet_ids }
output "log_bucket_name" { value = module.logging.log_bucket_name }
output "cloudtrail_name" { value = module.security.cloudtrail_name }
output "admin_role_arn" { value = module.iam.admin_role_arn }
output "operator_role_arn" { value = module.iam.operator_role_arn }
output "auditor_role_arn" { value = module.iam.auditor_role_arn }
