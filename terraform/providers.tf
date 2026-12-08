provider "aws" {
  region = var.region

  default_tags {
    tags = {
      Project     = "quaystone"
      Environment = var.environment
      ManagedBy   = "terraform"
    }
  }
}
