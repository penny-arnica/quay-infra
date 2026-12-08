terraform {
  required_version = ">= 1.16.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.69.1"
    }
  }

  backend "s3" {
    bucket       = "quaystone-terraform-state"
    key          = "prod/core.tfstate"
    region       = "us-east-1"
    use_lockfile = true
  }
}
