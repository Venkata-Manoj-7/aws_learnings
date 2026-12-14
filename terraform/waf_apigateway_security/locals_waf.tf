locals {
  api_gateway_id        = var.api_gateway_id
  api_invoke_url        = "https://${var.api_gateway_id}.execute-api.${var.aws_region}.amazonaws.com/${var.api_gateway_stage}"
  api_gateway_stage_arn = "arn:aws:apigateway:${var.aws_region}::/restapis/${var.api_gateway_id}/stages/${var.api_gateway_stage}"
}