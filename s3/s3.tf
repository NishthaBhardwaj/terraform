terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "eu-central-1"

}

resource "aws_s3_bucket" "my_bucket" {
  bucket = var.bucket_name

  tags = {
    Name        = "My Bucket"
    Environment = "Dev"
  }
}

variable "bucket_name" {
  type        = string
  description = "My variable used to set the buckent name"
  default     = "my_default_bucket_name"

}

data "aws_s3_bucket" "my_external_bucket" {
  bucket = "not_management_by_us"
}

output "bucket_id" {
  value = aws_s3_bucket.my_bucket.id
}

locals {
  local_example = "This is a local variable"
}

module "my_module" {
  source = "./module-example"
}