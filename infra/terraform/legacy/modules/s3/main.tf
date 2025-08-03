
resource "aws_s3_bucket" "s3_bucket" {
  bucket        = format("%s-%s-%s", var.project_id, var.bucket_name, var.random_suffix_name)
  force_destroy = true
}

resource "aws_s3_object" "s3_bucket_object" {
  bucket = aws_s3_bucket.s3_bucket.id

  key    = var.s3_object_name
  source = var.s3_object_name
  etag   = filemd5(var.s3_object_name)
}
