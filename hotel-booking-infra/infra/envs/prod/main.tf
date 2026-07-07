module "network" {

  source = "../../modules/network"

  region      = var.region
  environment = var.environment
  vpc_cidr    = var.vpc_cidr
}

module "rds" {

  source = "../../modules/rds"

  environment         = var.environment
  private_subnets     = module.network.private_subnets
  instance_class      = var.instance_class
  backup_retention    = var.backup_retention
  deletion_protection = var.deletion_protection
  username            = var.db_username
  password            = var.db_password
  security_group      = aws_security_group.rds.id
}

module "ecs" {

  source = "../../modules/ecs"

  environment     = var.environment
  cpu             = var.cpu
  memory          = var.memory
  desired_count   = var.desired_count
  private_subnets = module.network.private_subnets
  security_group  = aws_security_group.ecs.id
}