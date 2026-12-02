resource "aws_api_gateway_deployment" "order_api_deployment" {
  rest_api_id = aws_api_gateway_rest_api.order_rest_api.id

  triggers = {
    redeployment = sha1(jsonencode([
      aws_api_gateway_integration.post_orders_lambda.uri,
      aws_api_gateway_integration.get_order_by_id_lambda.uri,
      aws_api_gateway_integration.put_order_by_id_lambda.uri,
      aws_api_gateway_integration.delete_order_by_id_lambda.uri,
      aws_api_gateway_resource.orders.id,
      aws_api_gateway_resource.order_by_id.id,
      aws_api_gateway_method.post_orders.id,
      aws_api_gateway_integration.post_orders_lambda.id,
      aws_api_gateway_method.get_order_by_id.id,
      aws_api_gateway_integration.get_order_by_id_lambda.id,
      aws_api_gateway_method.put_order_by_id.id,
      aws_api_gateway_integration.put_order_by_id_lambda.id,
      aws_api_gateway_method.delete_order_by_id.id,
      aws_api_gateway_integration.delete_order_by_id_lambda.id
    ]))
  }

  lifecycle {
    create_before_destroy = true
  }
}