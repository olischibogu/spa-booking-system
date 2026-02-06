resource "aws_dynamodb_table" "booking_table" {
  name         = var.table_name
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "booking_id"

  attribute {
    name = "booking_id"
    type = "S"
  }

  tags = {
    Name = var.table_name
  }
}