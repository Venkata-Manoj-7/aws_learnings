variable "aws_region" {
  description = "AWS region for the deployment"
  type        = string
  default     = "eu-north-1"
}

variable "order_lambda_name" {
  description = "Name of Lambda 1 (OrderApiLambda)"
  type        = string
  default     = "OrderApiLambda"
}

variable "terraform_lambda_name" {
  description = "Name of Lambda 3 (OrderApiLambda)"
  type        = string
  default     = "terraformlamdha"
}

variable "orders_table_name" {
  description = "DynamoDB table name passed to Lambda 1 environment"
  type        = string
  default     = "OrdersTf"
}

variable "price_lambda_name" {
  description = "Price calculation Lambda name passed to Lambda 1 environment"
  type        = string
  default     = "PriceCalculationLambdatf"
}