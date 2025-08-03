resource "aws_cloudfront_origin_access_control" "cloudfront_oac_s3" {
  name                              = "OAC-CF-S3"
  description                       = "The origin access control configuration for the Cloudfront distribution"
  origin_access_control_origin_type = "s3"
  signing_behavior                  = "always"
  signing_protocol                  = "sigv4"
}

resource "aws_cloudfront_distribution" "cf_cdn_spa" {
  comment             = format("%s-cf", var.project_id)
  enabled             = true
  default_root_object = "home/index.html"
  price_class         = "PriceClass_All"

  origin {
    domain_name              = var.bucket_domain
    origin_access_control_id = aws_cloudfront_origin_access_control.cloudfront_oac_s3.id
    origin_id                = "${var.bucket_name}-origin"
  }

  default_cache_behavior {
    allowed_methods        = ["GET", "HEAD", "DELETE", "OPTIONS", "PATCH", "POST", "PUT"]
    cached_methods         = ["GET", "HEAD"]
    min_ttl                = "0"
    default_ttl            = "300"
    max_ttl                = "1200"
    target_origin_id       = "${var.bucket_name}-origin"
    viewer_protocol_policy = "allow-all"
    #viewer_protocol_policy = "redirect-to-https"
    compress               = true

    forwarded_values {
      query_string = true
      cookies {
        forward = "all"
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

  tags = {
    Name = format("%s-cf", var.project_id)
  }
}
