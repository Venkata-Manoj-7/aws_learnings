variable "aws_region" {
  description = "AWS region where the provider deploys resources"
  type        = string
  default     = "eu-north-1"
}
variable "producer_function_name" {
  description = "Name of the producer Lambda function"
  type        = string
  default     = "AsyncProducerLambda"
}

variable "consumer_function_name" {
  description = "Name of the consumer Lambda function"
  type        = string
  default     = "AsyncConsumerLambda"
}