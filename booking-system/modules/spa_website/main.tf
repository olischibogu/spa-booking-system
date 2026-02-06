provider "aws" {
  region = "us-east-1"
}

# -------------------------------
# S3 Bucket
# -------------------------------
resource "aws_s3_bucket" "spa_site" {
  bucket = "olisspa"

  tags = {
    Project = "CLOUD9_SPA"
  }
}

resource "aws_s3_bucket_website_configuration" "spa_site" {
  bucket = aws_s3_bucket.spa_site.id

  index_document {
    suffix = "index.html"
  }
}

resource "aws_s3_bucket_public_access_block" "spa_site" {
  bucket = aws_s3_bucket.spa_site.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# -------------------------------
# CloudFront Origin Access Identity
# -------------------------------
resource "aws_cloudfront_origin_access_identity" "spa_identity" {
  comment = "OAI for Cloud9 SPA"
}

# -------------------------------
# S3 Bucket Policy for CloudFront OAI
# -------------------------------
resource "aws_s3_bucket_policy" "spa_site" {
  bucket = aws_s3_bucket.spa_site.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect    = "Allow"
        Principal = {
          AWS = aws_cloudfront_origin_access_identity.spa_identity.iam_arn
        }
        Action   = "s3:GetObject"
        Resource = "${aws_s3_bucket.spa_site.arn}/*"
      }
    ]
  })
}

# -------------------------------
# CloudFront Distribution
# -------------------------------
resource "aws_cloudfront_distribution" "spa_cdn" {
  enabled             = true
  default_root_object = "index.html"

  origin {
    domain_name = aws_s3_bucket.spa_site.bucket_regional_domain_name
    origin_id   = "spaS3Origin"

    s3_origin_config {
      origin_access_identity = aws_cloudfront_origin_access_identity.spa_identity.cloudfront_access_identity_path
    }
  }

  default_cache_behavior {
    target_origin_id       = "spaS3Origin"
    viewer_protocol_policy = "redirect-to-https"
    allowed_methods        = ["GET", "HEAD"]
    cached_methods         = ["GET", "HEAD"]

    forwarded_values {
      query_string = false
      cookies {
        forward = "none"
      }
    }
  }

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  viewer_certificate {
    cloudfront_default_certificate = true
  }
}