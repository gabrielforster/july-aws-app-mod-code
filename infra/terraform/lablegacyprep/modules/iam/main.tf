# ec2
data "aws_iam_policy_document" "trust_policy_ec2" {
  statement {
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["ec2.amazonaws.com"]
    }

    actions = [
      "sts:AssumeRole"
    ]
  }
}

resource "aws_iam_role" "ec2_ecommerce_app_role" {
  name               = format("%s-ec2-ecommerce-app-role", var.project_id)
  assume_role_policy = data.aws_iam_policy_document.trust_policy_ec2.json
}

resource "aws_iam_role_policy_attachment" "s3_access_policy_attach_app_ec2" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonS3FullAccess"
  role       = aws_iam_role.ec2_ecommerce_app_role.name
}

resource "aws_iam_role_policy_attachment" "eb_access_policy_attach_app_ec2" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEventBridgeFullAccess"
  role       = aws_iam_role.ec2_ecommerce_app_role.name
}

resource "aws_iam_role_policy_attachment" "ssm_policy_attach_app_ec2" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
  role       = aws_iam_role.ec2_ecommerce_app_role.name
}

resource "aws_iam_role_policy" "sm_access_policy_ecommerce_app_ec2" {
  name = format("%s-sm-access-policy-ecommerce-app-ec2", var.project_id)
  role = aws_iam_role.ec2_ecommerce_app_role.name

  policy = <<EOF
{
    "Version": "2012-10-17",
    "Statement": [{
        "Effect": "Allow",
        "Action": "secretsmanager:GetSecretValue",
        "Resource": "*"
    }]
}
EOF
}

resource "aws_iam_instance_profile" "ec2_ecommerce_inst_profile" {
  name = format("%s-ec2-ecommerce-inst-profile", var.project_id)
  role = aws_iam_role.ec2_ecommerce_app_role.name
}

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

resource "aws_iam_role_policy_attachment" "iam_role_policy_attachment_lambda_vpc_access_execution" {
  role       = aws_iam_role.lambda_exec_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaVPCAccessExecutionRole"
}

resource "aws_iam_role_policy_attachment" "ddb_access_policy_attach_lambda_exec_role" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonDynamoDBFullAccess"
  role       = aws_iam_role.lambda_exec_role.name
}

resource "aws_iam_role_policy" "sm_access_policy_lambda_exec_role" {
  name = format("%s-sm-access-policy-lambda-exec-role", var.project_id)
  role = aws_iam_role.lambda_exec_role.name

  policy = <<EOF
{
    "Version": "2012-10-17",
    "Statement": [{
        "Effect": "Allow",
        "Action": "secretsmanager:GetSecretValue",
        "Resource": "*"
    }]
}
EOF
}
