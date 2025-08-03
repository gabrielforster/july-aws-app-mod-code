output "result_entry" {
  value = jsondecode(data.aws_lambda_invocation.lambda_invocation.result)
}
