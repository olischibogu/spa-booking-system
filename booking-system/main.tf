provider "aws" {
  region = "us-east-1"  # change to your AWS region if needed
}

# DynamoDB Module
module "dynamodb_bookings" {
  source     = "./modules/dynamodb_bookings"
  table_name = "cloud9_bookings"
}

# Lambda Module
module "booking_lambda" {
  source         = "./modules/lambda_bookings"
  function_name  = "cloud9_booking_lambda"
  dynamodb_table = module.dynamodb_bookings.booking_table_name
  zip_file_path  = "./modules/lambda_bookings/lambda_bookings.zip"
}

# API Gateway Module
module "booking_api" {
  source     = "./modules/Api_gateway"
  lambda_arn = module.booking_lambda.lambda_arn
  depends_on = [module.booking_lambda]
}

output "api_url" {
  value       = module.booking_api.api_url
  description = "HTTP API endpoint for booking Lambda"
}