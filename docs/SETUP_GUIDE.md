# Setup Guide

This guide assumes you are using an Ubuntu EC2 instance and SSH into it with MobaXterm.

## Required AWS permissions

Use an IAM user or role with permission to create:

- VPC resources
- S3 buckets
- KMS keys
- IAM roles and policies
- CloudTrail
- AWS Config
- GuardDuty
- Security Hub
- Budgets

For a portfolio lab, AdministratorAccess is easiest. For production, use least privilege.

## Local tools installed by bootstrap script

- git
- unzip
- curl
- jq
- AWS CLI v2
- Terraform
- Checkov
- tfsec
- TFLint
- Gitleaks

## Remote state (one-time)

Before deploying the `dev` environment, bootstrap the S3 bucket and DynamoDB
table that hold Terraform state:

```bash
cd ~/fedramp-secure-landing-zone/terraform/bootstrap
terraform init
terraform apply
terraform output
```

Copy `terraform/environments/dev/backend.hcl.example` to `backend.hcl` and
fill in the `state_bucket_name` and `lock_table_name` values from the output
above. `backend.hcl` is gitignored — it's account-specific and shouldn't be
committed.

## Deployment path

All Terraform commands are run from:

```bash
cd ~/fedramp-secure-landing-zone/terraform/environments/dev
terraform init -backend-config=backend.hcl
```

## File to edit before deployment

```bash
nano terraform.tfvars
```

Set:

```hcl
aws_region      = "us-east-1"
project_name    = "fedramp-landing-zone"
environment     = "dev"
alert_email     = "your-email@example.com"
enable_nat_gateway = false
```

Use `enable_nat_gateway = false` to reduce cost.
