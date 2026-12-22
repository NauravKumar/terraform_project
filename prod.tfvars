# Values for the prod environment. Same code, different values.

region              = "ap-south-1"
az                  = "ap-south-1a"
name_prefix         = "naurav-prod"
vpc_cidr            = "10.2.0.0/16"
public_subnet_cidr  = "10.2.1.0/24"
private_subnet_cidr = "10.2.2.0/24"
instance_type       = "t3.medium"
key_name            = "nrk-tf-K_0.1"
private_key_name    = "nrk-private-key"
my_ip               = "0.0.0.0/0" # replace with your IP, for example 49.36.10.20/32
