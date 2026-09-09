data "aws_caller_identity" "current" {}
data "aws_region" "current" {}

module "network" {
  source             = "../../modules/network"
  project_name       = var.project_name
  environment        = var.environment
  vpc_cidr           = var.vpc_cidr
  enable_nat_gateway = var.enable_nat_gateway
}

module "logging" {
  source                   = "../../modules/logging"
  project_name             = var.project_name
  environment              = var.environment
  force_destroy_log_bucket = var.force_destroy_log_bucket
}

module "iam" {
  source       = "../../modules/iam"
  project_name = var.project_name
  environment  = var.environment
}

module "security" {
  source             = "../../modules/security"
  project_name       = var.project_name
  environment        = var.environment
  log_bucket_name    = module.logging.log_bucket_name
  cloudtrail_kms_key = module.logging.kms_key_arn
  account_id         = data.aws_caller_identity.current.account_id
}

module "config" {
  source          = "../../modules/config"
  project_name    = var.project_name
  environment     = var.environment
  log_bucket_name = module.logging.log_bucket_name
}

module "budget" {
  source       = "../../modules/budget"
  project_name = var.project_name
  environment  = var.environment
  alert_email  = var.alert_email
}
