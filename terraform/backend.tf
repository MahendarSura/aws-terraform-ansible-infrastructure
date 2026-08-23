terraform {
  # Configure an S3 backend here for shared state in a real AWS account.
  # backend "s3" {
  #   bucket         = "enterprise-platform-terraform-state"
  #   key            = "infrastructure/terraform.tfstate"
  #   region         = "us-east-1"
  #   dynamodb_table = "enterprise-platform-terraform-locks"
  #   encrypt        = true
  # }
}
