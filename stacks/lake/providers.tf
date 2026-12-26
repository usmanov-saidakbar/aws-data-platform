# aws region and default tags, where and how do we connect to aws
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