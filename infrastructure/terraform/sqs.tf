
resource "aws_sqs_queue" "order_notifications" {
  name                       = "${var.project_name}-${var.environment}-notifications"
  visibility_timeout_seconds = 60
  message_retention_seconds  = 345600

  sqs_managed_sse_enabled = true

  tags = {
    Project     = var.project_name
    Environment = var.environment
  }
}

resource "aws_sqs_queue" "order_notifications_dlq" {
  name                      = "${var.project_name}-${var.environment}-notifications-dlq"
  message_retention_seconds = 1209600

  sqs_managed_sse_enabled = true

  tags = {
    Project     = var.project_name
    Environment = var.environment
  }
}

resource "aws_sqs_queue_redrive_policy" "notifications" {
  queue_url = aws_sqs_queue.order_notifications.id

  redrive_policy = jsonencode({
    deadLetterTargetArn = aws_sqs_queue.order_notifications_dlq.arn
    maxReceiveCount     = 3
  })
}

output "notification_queue_url" {
  value = aws_sqs_queue.order_notifications.url
}

resource "aws_lambda_event_source_mapping" "notification_sqs" {
  event_source_arn = aws_sqs_queue.order_notifications.arn
  function_name    = aws_lambda_function.notification.arn
  batch_size       = 5
  enabled          = true
}
