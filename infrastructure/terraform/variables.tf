
variable "aws_region" {
  description = "AWS region for deployment"
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Project name"
  type        = string
  default     = "secure-serverless"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"
}
variable "budget_alert_email" {
  description = "Email address for AWS budget notifications"
  type        = string
  sensitive   = true
}
