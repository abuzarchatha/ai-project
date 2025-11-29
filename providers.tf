terraform {
  required_version = ">= 1.0.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0.0"
    }
  }

  # Example remote state backend (S3 + DynamoDB). Uncomment and set values to use.
  # backend "s3" {
  #   bucket         = "my-terraform-state-bucket"
  #   key            = "path/to/my/terraform.tfstate"
  #   region         = var.aws_region
  #   dynamodb_table = "terraform-locks"
  #   encrypt        = true
  # }
}

provider "aws" {
  region  = var.aws_region
  profile = "default"
  # Optional: specify a profile
  # profile = "default"
}
