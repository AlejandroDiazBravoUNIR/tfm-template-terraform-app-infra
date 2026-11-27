terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # Configuración parcial: bucket, key, región y tabla de locks se pasan en `terraform init`.
  backend "s3" {}
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = "tfm-idp"
      Environment = var.environment_name
      Application = var.app_name
      ManagedBy   = "terraform"
    }
  }
}
