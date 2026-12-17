
resource "aws_lambda_function" "order" {
  function_name    = "${var.project_name}-${var.environment}-order"
  role             = aws_iam_role.order_execution.arn
  handler          = "lambda_function.lambda_handler"
  runtime          = "python3.12"
  filename         = "order_function.zip"
  source_code_hash = filebase64sha256("order_function.zip")
  timeout          = 10
  memory_size      = 128

  environment {
    variables = {
      EVENT_BUS_NAME = aws_cloudwatch_event_bus.serverless.name
    }
  }

  tags = {
    Project     = var.project_name
    Environment = var.environment
  }
}

resource "aws_lambda_function" "payment" {
  function_name    = "${var.project_name}-${var.environment}-payment"
  role             = aws_iam_role.payment_execution.arn
  handler          = "lambda_function.lambda_handler"
  runtime          = "python3.12"
  filename         = "payment_function.zip"
  source_code_hash = filebase64sha256("payment_function.zip")
  timeout          = 10
  memory_size      = 128

  tags = {
    Project     = var.project_name
    Environment = var.environment
  }
}

resource "aws_lambda_function" "notification" {
  function_name    = "${var.project_name}-${var.environment}-notification"
  role             = aws_iam_role.notification_execution.arn
  handler          = "lambda_function.lambda_handler"
  runtime          = "python3.12"
  filename         = "notification_function.zip"
  source_code_hash = filebase64sha256("notification_function.zip")
  timeout          = 10
  memory_size      = 128

  tags = {
    Project     = var.project_name
    Environment = var.environment
  }
}
