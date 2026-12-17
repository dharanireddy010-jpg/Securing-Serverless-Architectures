
# Common Lambda trust policy
data "aws_iam_policy_document" "lambda_trust" {
  statement {
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["lambda.amazonaws.com"]
    }

    actions = ["sts:AssumeRole"]
  }
}

# Order Lambda execution role
resource "aws_iam_role" "order_execution" {
  name               = "${var.project_name}-${var.environment}-order-role"
  assume_role_policy = data.aws_iam_policy_document.lambda_trust.json

  tags = {
    Project     = var.project_name
    Environment = var.environment
  }
}

# Payment Lambda execution role
resource "aws_iam_role" "payment_execution" {
  name               = "${var.project_name}-${var.environment}-payment-role"
  assume_role_policy = data.aws_iam_policy_document.lambda_trust.json

  tags = {
    Project     = var.project_name
    Environment = var.environment
  }
}

# Notification Lambda execution role
resource "aws_iam_role" "notification_execution" {
  name               = "${var.project_name}-${var.environment}-notification-role"
  assume_role_policy = data.aws_iam_policy_document.lambda_trust.json

  tags = {
    Project     = var.project_name
    Environment = var.environment
  }
}

# CloudWatch logging permissions for Order
resource "aws_iam_role_policy_attachment" "order_logs" {
  role       = aws_iam_role.order_execution.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

# CloudWatch logging permissions for Payment
resource "aws_iam_role_policy_attachment" "payment_logs" {
  role       = aws_iam_role.payment_execution.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

# CloudWatch logging permissions for Notification
resource "aws_iam_role_policy_attachment" "notification_logs" {
  role       = aws_iam_role.notification_execution.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

# SQS consumer permissions for Notification Lambda only
resource "aws_iam_role_policy" "notification_sqs_access" {
  name = "${var.project_name}-notification-sqs-access"
  role = aws_iam_role.notification_execution.id

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Action = [
          "sqs:ReceiveMessage",
          "sqs:DeleteMessage",
          "sqs:GetQueueAttributes"
        ]

        Resource = aws_sqs_queue.order_notifications.arn
      }
    ]
  })
}

# Allow Order Lambda to publish events to the custom EventBridge bus
resource "aws_iam_role_policy" "order_eventbridge_access" {
  name = "${var.project_name}-order-eventbridge-access"
  role = aws_iam_role.order_execution.id

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"
        Action = [
          "events:PutEvents"
        ]
        Resource = aws_cloudwatch_event_bus.serverless.arn
      }
    ]
  })
}
