# Lambda
resource "aws_iam_role" "lambda_exec_role" {
  name = format("%s-lambda-exec-role", var.project_id)

  assume_role_policy = jsonencode({
    Statement = [{
      Action = "sts:AssumeRole"
      Effect = "Allow"
      Principal = {
        Service = "lambda.amazonaws.com"
      }
    }]
    Version = "2012-10-17"
  })
}

resource "aws_iam_role_policy" "lambda_role_cw_policy" {
  name = format("%s-lambda-role-cw-policy", var.project_id)
  role = aws_iam_role.lambda_exec_role.name

  policy = <<EOF
{
    "Version": "2012-10-17",
    "Statement": [{
        "Effect": "Allow",
        "Action": [
            "logs:CreateLogGroup",
            "logs:CreateLogStream",
            "logs:PutLogEvents"
        ],
        "Resource": "arn:aws:logs:*:*:*"
    }]
}
EOF
}

resource "aws_iam_role_policy_attachment" "ddb_access_policy_attach_lambda_exec_role" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonS3FullAccess"
  role       = aws_iam_role.lambda_exec_role.name
}
