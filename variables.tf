variable "bucket_name" {
  description = "The name of the S3 bucket to create"
  type        = string
}

variable "aws_region" {
  description = "The AWS region to create the bucket in"
  type        = string
  default     = "us-east-1"
}