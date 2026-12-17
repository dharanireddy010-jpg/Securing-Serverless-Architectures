
resource "aws_cloudwatch_event_bus" "serverless" {
  name = "${var.project_name}-${var.environment}-event-bus"

  tags = {
    Project     = var.project_name
    Environment = var.environment
  }
}

resource "aws_cloudwatch_event_rule" "order_events" {
  name           = "${var.project_name}-${var.environment}-order-events"
  description    = "Capture order events"
  event_bus_name = aws_cloudwatch_event_bus.serverless.name

  event_pattern = jsonencode({
    source = ["secure-serverless.orders"]
  })
}

resource "aws_cloudwatch_event_target" "notification" {
  rule           = aws_cloudwatch_event_rule.order_events.name
  event_bus_name = aws_cloudwatch_event_bus.serverless.name
  target_id      = "NotificationLambda"
  arn            = aws_lambda_function.notification.arn
}

resource "aws_lambda_permission" "eventbridge_notification" {
  statement_id  = "AllowEventBridgeInvokeNotification"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.notification.function_name
  principal     = "events.amazonaws.com"
  source_arn    = aws_cloudwatch_event_rule.order_events.arn
}
