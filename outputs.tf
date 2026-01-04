output "web_public_ip" {
  value = module.web_ec2.public_ip
}

output "vpc_id" {
  value = module.vpc.vpc_id
}
