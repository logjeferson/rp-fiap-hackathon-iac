terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
  backend "s3" {}
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project = "SolidaryTech"
      Environment = "Production"
      CostCenter = "NGO-CORE" 
    }
  }
}