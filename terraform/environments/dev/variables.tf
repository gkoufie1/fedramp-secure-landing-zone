variable "aws_region" { type = string }
variable "project_name" { type = string }
variable "environment" { type = string }
variable "alert_email" { type = string }
variable "enable_nat_gateway" { type = bool }
variable "vpc_cidr" { type = string }
variable "allowed_regions" { type = list(string) }

variable "force_destroy_log_bucket" {
  type        = bool
  default     = false
  description = "Allow `terraform destroy` to delete the audit-log bucket even if it still holds objects. Only set true for a throwaway lab you intend to tear down completely."
}
