terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = var.primary_provider
  alias  = "primary"
}

provider "aws" {
  region = var.secondary_provider
  alias  = "secondary"
}

