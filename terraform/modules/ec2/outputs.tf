output "instance_id" {
  description = "Application EC2 instance ID"
  value       = aws_instance.app.id
}

output "security_group_id" {
  description = "Application security group ID"
  value       = aws_security_group.app.id
}
