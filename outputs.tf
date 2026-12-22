# Printed after terraform apply, or with: terraform output
# Root outputs read the child modules' outputs: module.<name>.<output>

output "vpc_id" {
  value = module.vpc.vpc_id
}

output "public_instance_ip" {
  value = module.ec2.public_instance_ip
}

output "private_instance_ip" {
  value = module.ec2.private_instance_ip
}
