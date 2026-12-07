variable "api_gateway_domain" {
  description = "API Gateway invoke domain name (without https:// or stage path)"
  type        = string
  default     = "j4ye7zshe2.execute-api.eu-north-1.amazonaws.com"
}

variable "stage_name" {
  description = "API Gateway stage name used as origin_path"
  type        = string
  default     = "dev"
}

variable "api_name" {
  description = "API name used in CloudFront comments and origin identifiers"
  type        = string
  default     = "OrderApiTf"
}

variable "caching_disabled_policy_id" {
  description = "Managed CloudFront cache policy ID for CachingDisabled"
  type        = string
  default     = "4135ea2d-6df8-44a3-9df3-4b5a84be39ad"
}