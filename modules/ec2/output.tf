output "private_ip" { value = aws_instance.strapi.private_ip }
output "target_group_arn" { value = aws_lb_target_group.strapi_tg.arn }
output "key_pem" {
  value     = tls_private_key.ec2_key.private_key_pem
  sensitive = true
}


output "instance_name" { value = aws_instance.strapi.tags["Name"] }
