resource "aws_ssm_parameter" "ssm_parameter" {
  name  = format("/%s/%s", var.project_id, var.param_name)
  type  = "String"
  value = var.s3_bucket_uri
}
