variable "aws_region" {
  description = "AWS region for infrastructure"
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"
}

variable "project_name" {
  description = "Project name"
  type        = string
  default     = "enterprise-platform"
}

variable "vpc_cidr" {
  description = "VPC CIDR range"
  type        = string
  default     = "10.20.0.0/16"
}
