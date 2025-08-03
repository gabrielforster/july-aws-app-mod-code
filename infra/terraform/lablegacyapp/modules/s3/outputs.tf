
output "object_s3_uri" {
  value = "s3://${aws_s3_object.s3_bucket_object.bucket}/${aws_s3_object.s3_bucket_object.key}"
}
