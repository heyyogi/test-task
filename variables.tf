variable "aws_region" { default = "ap-south-1" }  # Mumbai for India
variable "vpc_cidr" { default = "10.0.0.0/16" }   #
variable "azs" { default = ["ap-south-1a", "ap-south-1b"] }
variable "public_subnets" { default = ["10.0.1.0/24", "10.0.2.0/24"] }
variable "private_subnets" { default = ["10.0.101.0/24", "10.0.102.0/24"] }
variable "instance_type" { default = "t3.micro" } #
variable "key_name" { default = "strapi-key" }  # Create manually or auto-generate
