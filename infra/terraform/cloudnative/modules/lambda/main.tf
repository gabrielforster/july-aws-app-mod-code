resource "aws_lambda_function" "lambda_provision_db" {
  function_name = format("%s-%s-lambda", var.project_id, var.function_name)
  description   = format("%s-%s-lambda", var.project_id, var.function_name)
  handler       = "index.lambda_handler"
  runtime       = var.runtime
  role          = var.lambda_exec_role
  memory_size   = 512
  timeout       = 300
  filename      = var.lambda_filename

  vpc_config {
    subnet_ids         = var.private_subnets
    security_group_ids = [var.lambda_sg]
  }

  environment {
    variables = {
      ECOM_DB_PAY_SECRET_NAME  = var.sm_payments_secret_name
      ECOM_DB_SHIP_SECRET_NAME = var.sm_shipments_secret_name
      ECOM_DDB_TABLE_NAME      = var.ddb_table_name
    }
  }
}

data "aws_lambda_invocation" "lambda_invocation" {
  function_name = aws_lambda_function.lambda_provision_db.function_name

  input = <<JSON
{
  "key1": "value1",
  "key2": "value2"
}
JSON
}
