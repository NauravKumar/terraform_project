provider "aws" {
  region = "ap-south-1"

}

resource "aws_vpc" "naurav_example" {
    cidr_block = "10.0.0.0/16"
    instance_tenancy = "default"
    enable_dns_hostnames = "true"
    tags = {
        Name = "naurav_vpc"
    }

  
}