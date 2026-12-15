# Root module entry point.
# Network and compute resources will be composed from ./modules.
#
# Example (uncomment after the child modules are implemented):
#
# module "network" {
#   source      = "./modules/network"
#   vpc_cidr    = var.vpc_cidr
#   environment = var.environment
# }
#
# module "compute" {
#   source        = "./modules/compute"
#   subnet_id     = module.network.public_subnet_id
#   environment   = var.environment
#   allowed_ssh_cidr = var.allowed_ssh_cidr
# }
