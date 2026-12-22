# Inputs of the ec2 module. The root main.tf passes these in,
# some of them taken from the vpc module's outputs.

variable "name_prefix" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "public_subnet_id" {
  type = string
}

variable "private_subnet_id" {
  type = string
}

variable "instance_type" {
  type = string
}

variable "key_name" {
  type = string
}

variable "private_key_name" {
  type = string
}

variable "my_ip" {
  type = string
}
