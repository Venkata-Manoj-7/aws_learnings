resource "aws_dynamodb_table" "orders" {
  name         = "OrdersTf"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "orderId"

  attribute {
    name = "orderId"
    type = "N"
  }
}