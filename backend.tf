terraform {
 backend "s3" {
   bucket = "naurav-tfstate-30211810"
   key    = "terraform_project/terraform.tfstate"
   region = "ap-south-1"
 }
}
