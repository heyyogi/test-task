output "alb_dns" { value = module.alb.alb_dns_name }
output "ec2_private_ip" { value = module.ec2.private_ip }
output "key_name" { value = var.key_name }
output "vpc_id" { value = module.vpc.vpc_id }
output "public_subnets" { value = module.vpc.public_subnets }
output "private_subnets" { value = module.vpc.private_subnets }
output "ec2_sg_id" { value = module.security.ec2_sg_id }
output "alb_sg_id" { value = module.security.alb_sg_id }
output "aws_instance_name" {
  value = module.ec2.instance_name
}