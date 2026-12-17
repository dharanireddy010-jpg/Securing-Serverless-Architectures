
resource "aws_cloudwatch_metric_alarm" "order_lambda_errors" {
  alarm_name          = "${var.project_name}-${var.environment}-order-errors"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 1
  metric_name         = "Errors"
  namespace           = "AWS/Lambda"
  period              = 60
  statistic           = "Sum"
  threshold           = 0
  treat_missing_data  = "notBreaching"

  dimensions = {
    FunctionName = aws_lambda_function.order.function_name
  }

  tags = {
    Project     = var.project_name
    Environment = var.environment
  }
}

resource "aws_cloudwatch_metric_alarm" "payment_lambda_errors" {
  alarm_name          = "${var.project_name}-${var.environment}-payment-errors"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 1
  metric_name         = "Errors"
  namespace           = "AWS/Lambda"
  period              = 60
  statistic           = "Sum"
  threshold           = 0
  treat_missing_data  = "notBreaching"

  dimensions = {
    FunctionName = aws_lambda_function.payment.function_name
  }
}

resource "aws_cloudwatch_metric_alarm" "notification_lambda_errors" {
  alarm_name          = "${var.project_name}-${var.environment}-notification-errors"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 1
  metric_name         = "Errors"
  namespace           = "AWS/Lambda"
  period              = 60
  statistic           = "Sum"
  threshold           = 0
  treat_missing_data  = "notBreaching"

  dimensions = {
    FunctionName = aws_lambda_function.notification.function_name
  }
}

resource "aws_cloudwatch_dashboard" "serverless" {
  dashboard_name = "${var.project_name}-${var.environment}-dashboard"

  dashboard_body = jsonencode({
    widgets = [
      {
        type   = "metric"
        width  = 24
        height = 6
        properties = {
          title  = "Lambda Errors"
          view   = "timeSeries"
          region = var.aws_region
          metrics = [
            ["AWS/Lambda", "Errors", "FunctionName", aws_lambda_function.order.function_name],
            ["AWS/Lambda", "Errors", "FunctionName", aws_lambda_function.payment.function_name],
            ["AWS/Lambda", "Errors", "FunctionName", aws_lambda_function.notification.function_name]
          ]
        }
      }
    ]
  })
}
