module "vpc" {
  source = "./modules/vpc"
  # Pass vars
}

module "security" {
  source = "./modules/security"
  vpc_id = module.vpc.vpc_id
}

module "ec2" {
  source           = "./modules/ec2"
  vpc_id           = module.vpc.vpc_id
  private_subnet_id = module.vpc.private_subnets[0]
  sg_id            = module.security.ec2_sg_id
  key_name         = var.key_name
  depends_on       = [module.vpc]
}

module "alb" {
  source              = "./modules/alb"
  vpc_id              = module.vpc.vpc_id
  public_subnet_ids   = module.vpc.public_subnets
  sg_id               = module.security.alb_sg_id
  target_group_arn    = module.ec2.target_group_arn  # For health checks
  ec2_private_ip      = module.ec2.private_ip
  depends_on          = [module.ec2]
}
