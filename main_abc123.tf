terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Configure the AWS Provider
provider "aws" {
  region = "us-west-2" # You can change this to your preferred region
}

# Create an S3 bucket
resource "aws_s3_bucket" "example_bucket" {
  bucket = "my-unique-terraform-bucket-abc123" # Replace with a globally unique name

  tags = {
    Name        = "ExampleTerraformBucket"
    Environment = "Dev"
  }
}