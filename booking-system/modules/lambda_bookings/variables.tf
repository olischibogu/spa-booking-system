variable "function_name" {
  type        = string
  description = "Name of the Lambda function"
}

variable "dynamodb_table" {
  type        = string
  description = "DynamoDB table name to store bookings"
}

variable "zip_file_path" {
  type        = string
  description = "Path to the Lambda zip file"
}