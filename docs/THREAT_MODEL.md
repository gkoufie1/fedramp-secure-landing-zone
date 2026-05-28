# Threat Model

## Assets

- AWS account
- Terraform state
- Audit logs
- IAM roles and policies
- Network boundaries
- Compliance evidence

## Threats and mitigations

| Threat | Mitigation |
|---|---|
| Compromised IAM credentials | MFA, short-lived roles, GuardDuty, CloudTrail |
| Disabled logging | IAM/SCP guardrails, CloudTrail monitoring |
| Public S3 exposure | S3 public access block, Config rules, Checkov |
| Overprivileged IAM | Least privilege roles, IAM Access Analyzer |
| Unencrypted data | KMS, Config rules, Terraform policy checks |
| Unauthorized network access | Private subnets, restricted security groups |
| IaC drift | Terraform plan review, AWS Config |
