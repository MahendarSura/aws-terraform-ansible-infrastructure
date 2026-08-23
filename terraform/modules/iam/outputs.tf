output "ec2_role_arn" {
  description = "IAM role ARN for EC2"
  value       = aws_iam_role.ec2.arn
}

output "ec2_role_name" {
  description = "IAM role name for EC2"
  value       = aws_iam_role.ec2.name
}
