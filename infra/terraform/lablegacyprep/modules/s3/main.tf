
resource "aws_s3_bucket" "s3_bucket" {
  bucket        = format("%s-%s-%s", var.project_id, var.bucket_name, var.random_suffix_name)
  force_destroy = true
}

resource "aws_s3_bucket_versioning" "versioning_example" {
  bucket = aws_s3_bucket.s3_bucket.id
  versioning_configuration {
    status = "Enabled"
  }
}
