terraform {
  required_version = ">= 1.6.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket         = "grabpic-tfstate-256360026226-ap-south-1"
    key            = "drive-face-dashboard/terraform.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "grabpic-tf-lock-ap-south-1"
    encrypt        = true
  }
}

provider "aws" {
  region = var.region

  default_tags {
    tags = {
      Project     = var.project_name
      Environment = var.environment
      ManagedBy   = "terraform"
    }
  }
}
