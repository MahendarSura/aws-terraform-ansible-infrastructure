output "instance_id" {
  description = "Application EC2 instance ID."
  value       = aws_instance.app.id
}

output "private_ip" {
  description = "Private IP address of the application instance."
  value       = aws_instance.app.private_ip
}

output "security_group_id" {
  description = "Application security group ID."
  value       = aws_security_group.app.id
}

output "instance_profile_name" {
  description = "EC2 instance profile name."
  value       = aws_iam_instance_profile.app.name
}
