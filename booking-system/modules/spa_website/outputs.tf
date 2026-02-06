output "cloudfront_url" {
  value       = aws_cloudfront_distribution.spa_cdn.domain_name
  description = "CloudFront URL for SPA website"
}