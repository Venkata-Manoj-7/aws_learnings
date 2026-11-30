# POST /ordersTf
resource "aws_api_gateway_method" "post_orders" {
  rest_api_id   = aws_api_gateway_rest_api.order_rest_api.id
  resource_id   = aws_api_gateway_resource.orders.id
  http_method   = "POST"
  authorization = "NONE"
}

resource "aws_api_gateway_integration" "post_orders_lambda" {
  rest_api_id             = aws_api_gateway_rest_api.order_rest_api.id
  resource_id             = aws_api_gateway_resource.orders.id
  http_method             = aws_api_gateway_method.post_orders.http_method
  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = aws_lambda_function.order_api.invoke_arn
}

# GET /ordersTf/{orderIdTf}
resource "aws_api_gateway_method" "get_order_by_id" {
  rest_api_id   = aws_api_gateway_rest_api.order_rest_api.id
  resource_id   = aws_api_gateway_resource.order_by_id.id
  http_method   = "GET"
  authorization = "NONE"
}

resource "aws_api_gateway_integration" "get_order_by_id_lambda" {
  rest_api_id             = aws_api_gateway_rest_api.order_rest_api.id
  resource_id             = aws_api_gateway_resource.order_by_id.id
  http_method             = aws_api_gateway_method.get_order_by_id.http_method
  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = aws_lambda_function.order_api.invoke_arn
}

# PUT /ordersTf/{orderIdTf}
resource "aws_api_gateway_method" "put_order_by_id" {
  rest_api_id   = aws_api_gateway_rest_api.order_rest_api.id
  resource_id   = aws_api_gateway_resource.order_by_id.id
  http_method   = "PUT"
  authorization = "NONE"
}

resource "aws_api_gateway_integration" "put_order_by_id_lambda" {
  rest_api_id             = aws_api_gateway_rest_api.order_rest_api.id
  resource_id             = aws_api_gateway_resource.order_by_id.id
  http_method             = aws_api_gateway_method.put_order_by_id.http_method
  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = aws_lambda_function.order_api.invoke_arn
}

# DELETE /ordersTf/{orderIdTf}
resource "aws_api_gateway_method" "delete_order_by_id" {
  rest_api_id   = aws_api_gateway_rest_api.order_rest_api.id
  resource_id   = aws_api_gateway_resource.order_by_id.id
  http_method   = "DELETE"
  authorization = "NONE"
}

resource "aws_api_gateway_integration" "delete_order_by_id_lambda" {
  rest_api_id             = aws_api_gateway_rest_api.order_rest_api.id
  resource_id             = aws_api_gateway_resource.order_by_id.id
  http_method             = aws_api_gateway_method.delete_order_by_id.http_method
  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = aws_lambda_function.order_api.invoke_arn
}