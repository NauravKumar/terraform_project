# All input values for this project. Change values here, not in vpc.tf

variable "region" {
  description = "AWS region"
  default     = "ap-south-1" # Mumbai
}

variable "az" {
  description = "Availability Zone inside the region"
  default     = "ap-south-1a"
}

variable "key_name" {
  description = "Key pair (.ppk) for the public instance, used in PuTTY"
  default     = "nrk-tf-K_0.1"
}

variable "private_key_name" {
  description = "Key pair (.pem) for the private instance"
  default     = "nrk-private-key"
}

variable "my_ip" {
  description = "Your public IP with /32, allowed to SSH into the public instance"
  default     = "0.0.0.0/0" # replace with your IP, for example 49.36.10.20/32
}
