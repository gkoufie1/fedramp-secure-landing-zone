output "admin_role_arn" { value = aws_iam_role.admin.arn }
output "operator_role_arn" { value = aws_iam_role.operator.arn }
output "auditor_role_arn" { value = aws_iam_role.auditor.arn }
