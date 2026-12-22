# Root module: sets the provider and CALLS the child modules.
# The actual resources are created inside modules/vpc and modules/ec2.

provider "aws" {
  region = var.region
}

# Network: VPC, Internet Gateway, subnets, NAT Gateway, route tables
module "vpc" {
  source = "./modules/vpc"

  name_prefix         = var.name_prefix
  vpc_cidr            = var.vpc_cidr
  public_subnet_cidr  = var.public_subnet_cidr
  private_subnet_cidr = var.private_subnet_cidr
  az                  = var.az
}

# Servers: security groups and the public and private instances.
# It uses outputs from the vpc module, which is how modules connect.
module "ec2" {
  source = "./modules/ec2"

  name_prefix       = var.name_prefix
  vpc_id            = module.vpc.vpc_id
  public_subnet_id  = module.vpc.public_subnet_id
  private_subnet_id = module.vpc.private_subnet_id
  instance_type     = var.instance_type
  key_name          = var.key_name
  private_key_name  = var.private_key_name
  my_ip             = var.my_ip
}
