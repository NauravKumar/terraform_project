# State is stored in S3. Each workspace (dev, uat, prod) gets its own
# state file automatically, under env:/<workspace>/ in the bucket.
terraform {
  backend "s3" {
    bucket = "naurav-tfstate-30211810"
    key    = "terraform_project/terraform.tfstate"
    region = "ap-south-1"
  }
}
