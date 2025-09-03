terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    use_lockfile = true
    region       = "us-east-1"

  }

}


provider "aws" {
  region = var.region
}