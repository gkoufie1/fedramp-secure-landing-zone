# FedRAMP/NIST Secure AWS Landing Zone

A GitHub portfolio project that builds a FedRAMP/NIST-aligned AWS secure landing zone using Terraform, GitHub Actions, AWS security services, IAM least privilege, centralized logging, compliance checks, and operational runbooks.

> This is not an official FedRAMP authorization package. It is a practical engineering implementation that demonstrates controls and patterns commonly used in regulated AWS environments.

## What this project builds

- Secure VPC with public/private subnets
- S3 log archive bucket with encryption, versioning, lifecycle, and public access blocks
- CloudTrail organization-style audit logging into S3
- AWS Config recorder and managed compliance rules
- GuardDuty threat detection
- Security Hub with CIS AWS Foundations controls
- IAM admin/operator/read-only roles
- IAM password policy
- Design goal: SSM-only access for any future compute, no SSH bastion (no compute layer is provisioned yet in this repo's Terraform)
- KMS keys for encryption
- Budget alerts
- GitHub Actions DevSecOps pipeline
- Checkov, tfsec, TFLint, Gitleaks scanning
- Compliance documentation mapped to NIST/FedRAMP-style controls
- Incident response and operational runbooks

## Repository layout

```text
fedramp-secure-landing-zone/
├── .github/workflows/
├── compliance/
├── diagrams/
├── docs/
├── policies/
├── runbooks/
├── scripts/
└── terraform/
    ├── environments/dev/
    └── modules/
```

## Quick start

```bash
git clone <your-repo-url>
cd fedramp-secure-landing-zone
./scripts/bootstrap-ubuntu.sh

# One-time: create the remote state bucket + lock table
cd terraform/bootstrap
terraform init
terraform apply
terraform output   # note state_bucket_name and lock_table_name

cd ../environments/dev
cp terraform.tfvars.example terraform.tfvars
cp backend.hcl.example backend.hcl   # fill in the bucket/table from the outputs above
terraform init -backend-config=backend.hcl
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
```

## Destroy lab resources

```bash
cd terraform/environments/dev
terraform destroy
```

## Important cost note

This project can create AWS resources that cost money, including NAT Gateway, AWS Config, GuardDuty, Security Hub, CloudTrail storage, and VPC endpoints if enabled. For low-cost labs, set `enable_nat_gateway = false` in `terraform.tfvars`.
