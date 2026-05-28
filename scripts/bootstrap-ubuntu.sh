#!/usr/bin/env bash
set -euo pipefail

sudo apt-get update -y
sudo apt-get install -y unzip curl wget git jq python3-pip gnupg software-properties-common lsb-release

# AWS CLI v2
if ! command -v aws >/dev/null 2>&1; then
  curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "/tmp/awscliv2.zip"
  unzip -q /tmp/awscliv2.zip -d /tmp
  sudo /tmp/aws/install
fi

# Terraform
if ! command -v terraform >/dev/null 2>&1; then
  wget -O- https://apt.releases.hashicorp.com/gpg | gpg --dearmor | sudo tee /usr/share/keyrings/hashicorp-archive-keyring.gpg >/dev/null
  echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list
  sudo apt-get update -y
  sudo apt-get install -y terraform
fi

python3 -m pip install --user checkov

# tfsec
if ! command -v tfsec >/dev/null 2>&1; then
  curl -s https://raw.githubusercontent.com/aquasecurity/tfsec/master/scripts/install_linux.sh | bash
  sudo mv tfsec /usr/local/bin/tfsec || true
fi

# tflint
if ! command -v tflint >/dev/null 2>&1; then
  curl -s https://raw.githubusercontent.com/terraform-linters/tflint/master/install_linux.sh | bash
fi

# gitleaks
if ! command -v gitleaks >/dev/null 2>&1; then
  GITLEAKS_VERSION="8.18.4"
  wget -q "https://github.com/gitleaks/gitleaks/releases/download/v${GITLEAKS_VERSION}/gitleaks_${GITLEAKS_VERSION}_linux_x64.tar.gz" -O /tmp/gitleaks.tar.gz
  tar -xzf /tmp/gitleaks.tar.gz -C /tmp gitleaks
  sudo mv /tmp/gitleaks /usr/local/bin/gitleaks
fi

echo "Installed versions:"
aws --version || true
terraform version || true
tflint --version || true
tfsec --version || true
gitleaks version || true
checkov --version || true
