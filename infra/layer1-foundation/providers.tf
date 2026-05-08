terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = ">= 6.40.0"
    }
  }

  backend "s3" {
    bucket = "akshaydurgade-tf-state-bucket"
    key    = "azodha/layer1-foundation"
    region = "us-east-1"
  }
}

provider "aws" {
  region = local.config.aws_region
}