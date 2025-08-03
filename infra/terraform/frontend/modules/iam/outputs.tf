output "lambda_exec_role" {
  description = "The ARN for the lambda role"
  value       = aws_iam_role.lambda_exec_role.arn
}
