resource "aws_lambda_function" "lambda_function" {
  function_name = format("%s-%s-lambda", var.project_id, var.function_name)
  description   = format("%s-%s-lambda", var.project_id, var.function_name)
  handler       = "index.lambda_handler"
  runtime       = var.runtime
  role          = var.lambda_exec_role
  memory_size   = 512
  timeout       = 300
  filename      = var.lambda_filename

  environment {
    variables = {
      ECOM_BACKEND_PROTOCOL = var.backend_protocol
      ECOM_BACKEND_HOST     = var.backend_host
    }
  }
}
