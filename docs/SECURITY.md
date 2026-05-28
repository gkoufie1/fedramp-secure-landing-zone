# Security Controls

## Encryption

- S3 log archive bucket uses SSE-KMS.
- CloudTrail uses KMS encryption.
- Terraform defines KMS aliases for clear ownership.

## Logging

- CloudTrail records management events.
- AWS Config records resource configuration changes.
- VPC Flow Logs can be added as an enhancement.

## Identity

- IAM roles are created for admin, operator, and auditor access.
- Password policy enforces length, complexity, and rotation.
- Break-glass access should be documented and monitored.

## Network

- Workloads should run in private subnets.
- Administrative access should use SSM Session Manager instead of SSH.
- Security groups should not expose broad ingress.

## CI/CD security

The GitHub Actions workflow runs:

- Terraform format check
- Terraform validation
- TFLint
- Checkov
- tfsec
- Gitleaks
