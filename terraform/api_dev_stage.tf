resource "aws_api_gateway_stage" "dev" {
  deployment_id = aws_api_gateway_deployment.order_api_deployment.id
  rest_api_id   = aws_api_gateway_rest_api.order_rest_api.id
  stage_name    = "dev"
}