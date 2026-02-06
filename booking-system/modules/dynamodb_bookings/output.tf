output "booking_table_name" {
  value       = aws_dynamodb_table.booking_table.name
  description = "DynamoDB table name for bookings"
}