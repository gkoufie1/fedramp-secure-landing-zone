#!/usr/bin/env bash
set -euo pipefail
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"
terraform fmt -check -recursive terraform
cd terraform/environments/dev
terraform init -backend=false
terraform validate
cd "$ROOT_DIR"
tflint --recursive || true
tfsec terraform || true
checkov -d terraform || true
gitleaks detect --source . --redact || true
