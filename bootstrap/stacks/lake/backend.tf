# backend is used for to state location and locking , for example 
# where does terrafomr stores itrs memory 
terraform {
  backend "s3" {
    bucket       = "aws-data-platform-tfstate-saidakbarusmanovv"
    key          = "bootstrap/terraform.tfstate"
    region       = "ap-south-1"
    use_lockfile = true
  }
}