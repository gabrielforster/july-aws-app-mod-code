output "ec2-inst-profile" {
  description = "The ARN for EC2 instance profile"
  value       = aws_iam_instance_profile.ec2_ecommerce_inst_profile.name
}

output "lambda_exec_role" {
  description = "The ARN for the lambda role"
  value       = aws_iam_role.lambda_exec_role.arn
}
