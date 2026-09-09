variable "project_name" { type = string }
variable "environment" { type = string }

variable "force_destroy_log_bucket" {
  type        = bool
  default     = false
  description = "Allow Terraform to delete the audit-log bucket even if it still contains objects. Keep false for real environments; audit logs should not be destroyable by a routine `terraform destroy`."
}
