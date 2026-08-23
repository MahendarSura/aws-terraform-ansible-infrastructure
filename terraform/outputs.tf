output "vpc_id" {
  description = "VPC ID."
  value       = module.vpc.vpc_id
}

output "vpc_cidr" {
  description = "VPC CIDR block."
  value       = module.vpc.vpc_cidr
}

output "public_subnet_ids" {
  description = "Public subnet IDs."
  value       = module.vpc.public_subnet_ids
}

output "private_subnet_ids" {
  description = "Private subnet IDs."
  value       = module.vpc.private_subnet_ids
}

output "ec2_instance_id" {
  description = "Application EC2 instance ID."
  value       = module.ec2.instance_id
}

output "ec2_private_ip" {
  description = "Application EC2 private IP."
  value       = module.ec2.private_ip
}

output "ec2_security_group_id" {
  description = "Application EC2 security group ID."
  value       = module.ec2.security_group_id
}

output "rds_endpoint" {
  description = "RDS endpoint."
  value       = module.rds.endpoint
  sensitive   = true
}

output "rds_port" {
  description = "RDS port."
  value       = module.rds.port
}

output "infrastructure_log_group" {
  description = "Infrastructure CloudWatch log group."
  value       = module.monitoring.infrastructure_log_group_name
}

output "application_log_group" {
  description = "Application CloudWatch log group."
  value       = module.monitoring.application_log_group_name
}

output "security_log_group" {
  description = "Security CloudWatch log group."
  value       = module.monitoring.security_log_group_name
}
