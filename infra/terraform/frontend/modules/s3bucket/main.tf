
resource "aws_s3_bucket" "s3_bucket" {
  bucket        = var.bucket_name
  force_destroy = true
}

resource "aws_s3_bucket_website_configuration" "s3_bucket_enable_website" {
  bucket = aws_s3_bucket.s3_bucket.id

  index_document {
    suffix = "home"
  }
}
