variable "aws_region" {
  description = "AWS region where the WAF will be created"
  type        = string
  default     = "eu-north-1"
}

variable "api_gateway_name" {
  description = "Name of the existing API Gateway REST API"
  type        = string
  default     = "OrderApiTf"
}

variable "api_gateway_stage" {
  description = "Existing API Gateway stage to protect"
  type        = string
  default     = "dev"
}

variable "api_gateway_id" {
  description = "Existing API Gateway REST API ID"
  type        = string
  default     = "j4ye7zshe2"
}
