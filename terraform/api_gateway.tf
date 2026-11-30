resource "aws_api_gateway_rest_api" "order_rest_api" {
  name        = "OrderApiTf"
  description = "REST API for Order Management in ${var.aws_region}"
}

resource "aws_api_gateway_resource" "orders" {
  rest_api_id = aws_api_gateway_rest_api.order_rest_api.id
  parent_id   = aws_api_gateway_rest_api.order_rest_api.root_resource_id
  path_part   = "order"
}

resource "aws_api_gateway_resource" "order_by_id" {
  rest_api_id = aws_api_gateway_rest_api.order_rest_api.id
  parent_id   = aws_api_gateway_resource.orders.id
  path_part   = "{orderId}"
}