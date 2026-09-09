terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # Remote state. Run terraform/bootstrap once to create the bucket and lock
  # table, then copy backend.hcl.example to backend.hcl with those outputs and
  # run: terraform init -backend-config=backend.hcl
  # CI uses `terraform init -backend=false`, which skips this block entirely.
  backend "s3" {}
}
