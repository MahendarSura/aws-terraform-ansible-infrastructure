resource "aws_cloudwatch_log_group" "infrastructure" {
  name              = "/aws/${var.project_name}/${var.environment}/infrastructure"
  retention_in_days = var.environment == "prod" ? 90 : 30

  tags = merge(
    var.tags,
    {
      Name        = "${var.project_name}-${var.environment}-logs"
      Environment = var.environment
      ManagedBy   = "Terraform"
    }
  )
}

resource "aws_cloudwatch_log_group" "application" {
  name              = "/aws/${var.project_name}/${var.environment}/application"
  retention_in_days = var.environment == "prod" ? 90 : 30

  tags = merge(
    var.tags,
    {
      Name        = "${var.project_name}-${var.environment}-application-logs"
      Environment = var.environment
      ManagedBy   = "Terraform"
    }
  )
}

resource "aws_cloudwatch_log_group" "security" {
  name              = "/aws/${var.project_name}/${var.environment}/security"
  retention_in_days = var.environment == "prod" ? 365 : 90

  tags = merge(
    var.tags,
    {
      Name        = "${var.project_name}-${var.environment}-security-logs"
      Environment = var.environment
      ManagedBy   = "Terraform"
    }
  )
}

resource "aws_cloudwatch_metric_alarm" "nat_gateway_errors" {
  alarm_name          = "${var.project_name}-${var.environment}-nat-gateway-errors"
  alarm_description   = "Monitors NAT gateway packet drop/error activity."
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "PacketsDropCount"
  namespace           = "AWS/NATGateway"
  period              = 300
  statistic           = "Sum"
  threshold           = 10
  treat_missing_data  = "notBreaching"

  tags = merge(
    var.tags,
    {
      Environment = var.environment
      ManagedBy   = "Terraform"
    }
  )
}
