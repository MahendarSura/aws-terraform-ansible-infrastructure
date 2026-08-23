variable "aws_region" {
  description = "AWS region for the production environment."
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Project name."
  type        = string
  default     = "enterprise-infra"
}

variable "environment" {
  description = "Deployment environment."
  type        = string
  default     = "prod"
}

variable "vpc_cidr" {
  description = "Production VPC CIDR."
  type        = string
  default     = "10.2.0.0/16"
}

variable "availability_zones" {
  description = "Availability zones used by the production environment."
  type        = list(string)
  default     = ["ap-south-1a", "ap-south-1b"]
}
