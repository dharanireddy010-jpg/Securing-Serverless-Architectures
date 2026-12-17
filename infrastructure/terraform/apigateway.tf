
resource "aws_apigatewayv2_api" "serverless_api" {
  name          = "${var.project_name}-${var.environment}-api"
  protocol_type = "HTTP"

  tags = {
    Project     = var.project_name
    Environment = var.environment
  }
}

resource "aws_apigatewayv2_integration" "order" {
  api_id                 = aws_apigatewayv2_api.serverless_api.id
  integration_type       = "AWS_PROXY"
  integration_uri        = aws_lambda_function.order.invoke_arn
  integration_method     = "POST"
  payload_format_version = "2.0"
}

resource "aws_apigatewayv2_integration" "payment" {
  api_id                 = aws_apigatewayv2_api.serverless_api.id
  integration_type       = "AWS_PROXY"
  integration_uri        = aws_lambda_function.payment.invoke_arn
  integration_method     = "POST"
  payload_format_version = "2.0"
}

resource "aws_apigatewayv2_integration" "notification" {
  api_id                 = aws_apigatewayv2_api.serverless_api.id
  integration_type       = "AWS_PROXY"
  integration_uri        = aws_lambda_function.notification.invoke_arn
  integration_method     = "POST"
  payload_format_version = "2.0"
}

resource "aws_apigatewayv2_authorizer" "cognito" {
  api_id           = aws_apigatewayv2_api.serverless_api.id
  name             = "cognito-jwt-authorizer"
  authorizer_type  = "JWT"
  identity_sources = ["$request.header.Authorization"]

  jwt_configuration {
    audience = [aws_cognito_user_pool_client.api.id]
    issuer   = "https://cognito-idp.${var.aws_region}.amazonaws.com/${aws_cognito_user_pool.main.id}"
  }
}

resource "aws_apigatewayv2_route" "order" {
  api_id             = aws_apigatewayv2_api.serverless_api.id
  route_key          = "POST /orders"
  target             = "integrations/${aws_apigatewayv2_integration.order.id}"
  authorization_type = "JWT"
  authorizer_id      = aws_apigatewayv2_authorizer.cognito.id
}

resource "aws_apigatewayv2_route" "payment" {
  api_id             = aws_apigatewayv2_api.serverless_api.id
  route_key          = "POST /payments"
  target             = "integrations/${aws_apigatewayv2_integration.payment.id}"
  authorization_type = "JWT"
  authorizer_id      = aws_apigatewayv2_authorizer.cognito.id
}

resource "aws_apigatewayv2_route" "notification" {
  api_id             = aws_apigatewayv2_api.serverless_api.id
  route_key          = "POST /notifications"
  target             = "integrations/${aws_apigatewayv2_integration.notification.id}"
  authorization_type = "JWT"
  authorizer_id      = aws_apigatewayv2_authorizer.cognito.id
}

resource "aws_apigatewayv2_stage" "dev" {
  api_id      = aws_apigatewayv2_api.serverless_api.id
  name        = "$default"
  auto_deploy = true

  tags = {
    Project     = var.project_name
    Environment = var.environment
  }
}

output "api_gateway_endpoint" {
  description = "HTTP API endpoint"
  value       = aws_apigatewayv2_api.serverless_api.api_endpoint
}

# Allow API Gateway to invoke Order Lambda
resource "aws_lambda_permission" "api_order" {
  statement_id  = "AllowAPIGatewayInvokeOrder"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.order.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_apigatewayv2_api.serverless_api.execution_arn}/*/*"
}

# Allow API Gateway to invoke Payment Lambda
resource "aws_lambda_permission" "api_payment" {
  statement_id  = "AllowAPIGatewayInvokePayment"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.payment.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_apigatewayv2_api.serverless_api.execution_arn}/*/*"
}

# Allow API Gateway to invoke Notification Lambda
resource "aws_lambda_permission" "api_notification" {
  statement_id  = "AllowAPIGatewayInvokeNotification"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.notification.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_apigatewayv2_api.serverless_api.execution_arn}/*/*"
}
