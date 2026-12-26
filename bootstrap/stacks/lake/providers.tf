provider "aws" {
  region = "ap-south-1"
  default_tags {
    tags = {
      project = "aws-data-platform",
      env     = "dev"
      owner   = "saidakbar"
    }
  }
}