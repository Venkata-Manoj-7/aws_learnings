variable "order_lambda_name" {
  description = "Name of Order API Lambda function"
  type        = string
  default     = "OrderApiLambda"
}

variable "price_lambda_name" {
  description = "Name of price calculation Lambda function"
  type        = string
  default     = "PriceCalculationLambdatf"
}

variable "orders_table_name" {
  description = "DynamoDB orders table name passed to Order API Lambda"
  type        = string
  default     = "OrdersTf"
}