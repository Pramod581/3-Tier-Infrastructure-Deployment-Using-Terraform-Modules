module "vpc" {
  source = "./modules/vpc"

  vpc_cidr        = var.vpc_cidr
  public_subnets  = var.public_subnets
  private_subnets = var.private_subnets
  azs             = var.azs
}

module "web_ec2" {
  source = "./modules/ec2"

  vpc_id     = module.vpc.vpc_id
  subnet_id  = module.vpc.public_subnet_ids[0]
  name       = "web-server"
  port       = 80
  user_data  = file("./scripts/web.sh")
}

module "app_ec2" {
  source = "./modules/ec2"

  vpc_id     = module.vpc.vpc_id
  subnet_id  = module.vpc.private_subnet_ids[0]
  name       = "app-server"
  port       = 80
  user_data  = file("./scripts/app.sh")
}

module "rds" {
  source = "./modules/rds"

  private_subnets = module.vpc.private_subnet_ids
  sg_id           = module.app_ec2.sg_id
}


