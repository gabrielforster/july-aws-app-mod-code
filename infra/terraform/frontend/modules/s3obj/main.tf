
resource "aws_s3_object" "s3_bucket_object" {
  bucket = var.bucket_id

  key    = var.s3_object_name
  source = var.s3_object_name
  etag   = filemd5(var.s3_object_name)
}
