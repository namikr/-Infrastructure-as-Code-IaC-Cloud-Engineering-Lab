variable "aws_region" {
  description = "AWS region for lab resources"
  type        = string
  default     = "ca-central-1"
}

variable "environment" {
  description = "Environment name used in resource tags"
  type        = string
  default     = "lab"
}

variable "vpc_cidr" {
  description = "CIDR block for the lab VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "allowed_ssh_cidr" {
  description = "Trusted IPv4 CIDR allowed to connect over SSH; set to your public IP /32"
  type        = string
  # Set in terraform.tfvars; do not use 0.0.0.0/0.
}
