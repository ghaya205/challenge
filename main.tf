terraform {
  required_version = ">= 1.10"

  required_providers {
   aws = {
  source  = "hashicorp/aws"
  version = "~> 6.0"
}

  }

  backend "s3" {
    bucket       = "tfstate-challenge-2026"
    key          = "challenge/terraform.tfstate"
    region       = "us-east-1"
    profile      = "challenge"
    use_lockfile = true
    
  }
}

provider "aws" {
  region  = "us-east-1"
  profile = "challenge"
}