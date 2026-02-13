provider "aws" {
  region = "us-east-1"
}

module "vpc" {
  source = "../modules/vpc"

  project_name        = var.project_name
  vpc_cidr            = var.vpc_cidr
  public_subnet_cidrs = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  availability_zones  = var.availability_zones
}

module "security_groups" {
  source = "../modules/security-groups"
  project_name  = var.project_name
  vpc_id        = module.vpc.vpc_id
  ingress_ports = var.ingress_ports
  allowed_ssh_cidr  = var.allowed_ssh_cidr
}

module "ec2" {
  source = "../modules/ec2"

  project_name      = var.project_name
  ami_id            = var.ami_id
  instance_type     = var.instance_type
  subnet_id         = module.vpc.public_subnet_ids[0]
  security_group_id = module.security_groups.web_sg_id
  key_name          = var.key_name
}

module "rds" {
  source = "../modules/rds"

  project_name   = var.project_name
  db_subnet_ids  = module.vpc.private_subnet_ids
  rds_sg_id      = module.security_groups.rds_sg_id
}



