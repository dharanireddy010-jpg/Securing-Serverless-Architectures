
output "aws_region" {
  description = "AWS deployment region"
  value       = var.aws_region
}

output "project_name" {
  description = "Project name"
  value       = var.project_name
}

output "environment" {
  description = "Deployment environment"
  value       = var.environment
}
output "order_lambda_name" {
  value = aws_lambda_function.order.function_name
}

output "payment_lambda_name" {
  value = aws_lambda_function.payment.function_name
}

output "notification_lambda_name" {
  value = aws_lambda_function.notification.function_name
}