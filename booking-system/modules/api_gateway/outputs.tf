output "api_url" {
  value       = aws_apigatewayv2_api.booking_api.api_endpoint
  description = "HTTP API endpoint for booking Lambda"
}