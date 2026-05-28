variable "aws_region" { type = string }
variable "project_name" { type = string }
variable "environment" { type = string }
variable "alert_email" { type = string }
variable "enable_nat_gateway" { type = bool }
variable "vpc_cidr" { type = string }
variable "allowed_regions" { type = list(string) }
