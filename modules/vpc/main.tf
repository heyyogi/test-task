module "vpc_core" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "~> 5.0"

  name = "strapi-vpc"
  cidr = var.vpc_cidr

  azs             = var.azs
  private_subnets = var.private_subnets
  public_subnets  = var.public_subnets

  enable_nat_gateway = true
  single_nat_gateway = false
  one_nat_gateway_per_az = true

  manage_default_security_group = false
}
