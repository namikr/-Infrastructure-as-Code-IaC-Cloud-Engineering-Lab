variable "subnet_id" {
  description = "Subnet ID where the instance will be deployed"
  type        = string
}

variable "environment" {
  description = "Environment name used in resource tags"
  type        = string
}

variable "allowed_ssh_cidr" {
  description = "Trusted IPv4 CIDR allowed to connect over SSH"
  type        = string
}
