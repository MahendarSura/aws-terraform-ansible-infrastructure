output "infrastructure_log_group_name" {
  description = "Infrastructure CloudWatch log group."
  value       = aws_cloudwatch_log_group.infrastructure.name
}

output "application_log_group_name" {
  description = "Application CloudWatch log group."
  value       = aws_cloudwatch_log_group.application.name
}

output "security_log_group_name" {
  description = "Security CloudWatch log group."
  value       = aws_cloudwatch_log_group.security.name
}

output "nat_gateway_alarm_name" {
  description = "NAT Gateway CloudWatch alarm name."
  value       = aws_cloudwatch_metric_alarm.nat_gateway_errors.alarm_name
}
