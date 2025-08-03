output "cf_arn" {
  value = aws_cloudfront_distribution.cf_cdn_spa.arn
}

output "cf_domain_name" {
  value = aws_cloudfront_distribution.cf_cdn_spa.domain_name
}
