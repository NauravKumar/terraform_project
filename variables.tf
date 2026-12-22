# Root variables. Their VALUES come from dev.tfvars, uat.tfvars or prod.tfvars.

variable "region" {
  description = "AWS region"
  type        = string
}

variable "az" {
  description = "Availability Zone inside the region"
  type        = string
}

variable "name_prefix" {
  description = "Added to every resource name, for example naurav-dev"
  type        = string
}

variable "vpc_cidr" {
  description = "IP range of the VPC"
  type        = string
}

variable "public_subnet_cidr" {
  description = "IP range of the public subnet"
  type        = string
}

variable "private_subnet_cidr" {
  description = "IP range of the private subnet"
  type        = string
}

variable "instance_type" {
  description = "EC2 size, smaller for dev and bigger for prod"
  type        = string
}

variable "key_name" {
  description = "Key pair (.ppk) for the public instance, used in PuTTY"
  type        = string
}

variable "private_key_name" {
  description = "Key pair (.pem) for the private instance"
  type        = string
}

variable "my_ip" {
  description = "Your public IP with /32, allowed to SSH into the public instance"
  type        = string
}
