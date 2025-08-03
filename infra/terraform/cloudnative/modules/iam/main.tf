data "aws_iam_policy_document" "eks_policy_assume_role" {
  statement {
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["eks.amazonaws.com"]
    }

    actions = ["sts:AssumeRole"]
  }
}

resource "aws_iam_role" "eks_cluster_role" {
  name               = format("%s-eks-cluster-role", var.project_id)
  assume_role_policy = data.aws_iam_policy_document.eks_policy_assume_role.json
}

resource "aws_iam_role_policy_attachment" "eks_role_cluster_attach_amazon_eks_cluster_policy" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSClusterPolicy"
  role       = aws_iam_role.eks_cluster_role.name
}

resource "aws_iam_role" "eks_node_group_role" {
  name = format("%s-eks-node-group-role", var.project_id)

  assume_role_policy = jsonencode({
    Statement = [{
      Action = "sts:AssumeRole"
      Effect = "Allow"
      Principal = {
        Service = "ec2.amazonaws.com"
      }
    }]
    Version = "2012-10-17"
  })
}

resource "aws_iam_role_policy_attachment" "eks_role_aAmazon_eks_worker_node_policy" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSWorkerNodePolicy"
  role       = aws_iam_role.eks_node_group_role.name
}

resource "aws_iam_role_policy_attachment" "eks_role_amazon_eks_cni_policy" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKS_CNI_Policy"
  role       = aws_iam_role.eks_node_group_role.name
}

resource "aws_iam_role_policy_attachment" "eks_role_amazon_ec2_container_registry_read_only" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly"
  role       = aws_iam_role.eks_node_group_role.name
}

resource "aws_iam_role_policy_attachment" "eks_role_cloud_watch_agent_server_policy" {
  policy_arn = "arn:aws:iam::aws:policy/CloudWatchAgentServerPolicy"
  role       = aws_iam_role.eks_node_group_role.name
}

data "aws_iam_policy_document" "trust_policy_pod_identity" {
  statement {
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["pods.eks.amazonaws.com"]
    }

    actions = [
      "sts:AssumeRole",
      "sts:TagSession"
    ]
  }
}

# order service dev
resource "aws_iam_role" "eks_orders_dev_pod_identity_role" {
  name               = "eks-orders-dev-pod-identity-role"
  assume_role_policy = data.aws_iam_policy_document.trust_policy_pod_identity.json
}

resource "aws_iam_role_policy_attachment" "ddb_access_policy_attach_orders_dev_identity_pod" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonDynamoDBFullAccess"
  role       = aws_iam_role.eks_orders_dev_pod_identity_role.name
}

resource "aws_iam_role_policy_attachment" "eb_access_policy_attach_orders_dev_identity_pod" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEventBridgeFullAccess"
  role       = aws_iam_role.eks_orders_dev_pod_identity_role.name
}

# order service prod
resource "aws_iam_role" "eks_orders_prod_pod_identity_role" {
  name               = "eks-orders-prod-pod-identity-role"
  assume_role_policy = data.aws_iam_policy_document.trust_policy_pod_identity.json
}

resource "aws_iam_role_policy_attachment" "ddb_access_policy_attach_orders_prod_identity_pod" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonDynamoDBFullAccess"
  role       = aws_iam_role.eks_orders_prod_pod_identity_role.name
}

resource "aws_iam_role_policy_attachment" "eb_access_policy_attach_orders_prod_identity_pod" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEventBridgeFullAccess"
  role       = aws_iam_role.eks_orders_prod_pod_identity_role.name
}

# payments service dev
resource "aws_iam_role" "eks_payments_dev_pod_identity_role" {
  name               = "eks-payments-dev-pod-identity-role"
  assume_role_policy = data.aws_iam_policy_document.trust_policy_pod_identity.json
}

resource "aws_iam_role_policy_attachment" "sqs_access_policy_attach_payments_dev_identity_pod" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonSQSFullAccess"
  role       = aws_iam_role.eks_payments_dev_pod_identity_role.name
}

resource "aws_iam_role_policy_attachment" "eb_access_policy_attach_payments_dev_identity_pod" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEventBridgeFullAccess"
  role       = aws_iam_role.eks_payments_dev_pod_identity_role.name
}

resource "aws_iam_role_policy" "sm_access_policy_payments_dev_identity_pod" {
  name = "sm-access-policy-payments-dev-identity-pod-policy"
  role = aws_iam_role.eks_payments_dev_pod_identity_role.name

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

# payments service prod
resource "aws_iam_role" "eks_payments_prod_pod_identity_role" {
  name               = "eks-payments-prod-pod-identity-role"
  assume_role_policy = data.aws_iam_policy_document.trust_policy_pod_identity.json
}

resource "aws_iam_role_policy_attachment" "sqs_access_policy_attach_payments_prod_identity_pod" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonSQSFullAccess"
  role       = aws_iam_role.eks_payments_prod_pod_identity_role.name
}

resource "aws_iam_role_policy_attachment" "eb_access_policy_attach_payments_prod_identity_pod" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEventBridgeFullAccess"
  role       = aws_iam_role.eks_payments_prod_pod_identity_role.name
}

resource "aws_iam_role_policy" "sm_access_policy_payments_prod_identity_pod" {
  name = "sm-access-policy-payments-prod-identity-pod-policy"
  role = aws_iam_role.eks_payments_prod_pod_identity_role.name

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

# shipments service dev
resource "aws_iam_role" "eks_shipments_dev_pod_identity_role" {
  name               = "eks-shipments-dev-pod-identity-role"
  assume_role_policy = data.aws_iam_policy_document.trust_policy_pod_identity.json
}

resource "aws_iam_role_policy_attachment" "sqs_access_policy_attach_shipments_dev_identity_pod" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonSQSFullAccess"
  role       = aws_iam_role.eks_shipments_dev_pod_identity_role.name
}

resource "aws_iam_role_policy" "sm_access_policy_shipments_dev_identity_pod" {
  name = "sm-access-policy-shipments-dev-identity-pod-policy"
  role = aws_iam_role.eks_shipments_dev_pod_identity_role.name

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

# shipments service prod
resource "aws_iam_role" "eks_shipments_prod_pod_identity_role" {
  name               = "eks-shipments-prod-pod-identity-role"
  assume_role_policy = data.aws_iam_policy_document.trust_policy_pod_identity.json
}

resource "aws_iam_role_policy_attachment" "sqs_access_policy_attach_shipments_prod_identity_pod" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonSQSFullAccess"
  role       = aws_iam_role.eks_shipments_prod_pod_identity_role.name
}

resource "aws_iam_role_policy" "sm_access_policy_shipments_prod_identity_pod" {
  name = "sm-access-policy-shipments-prod-identity-pod-policy"
  role = aws_iam_role.eks_shipments_prod_pod_identity_role.name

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

# customers service dev
resource "aws_iam_role" "eks_customers_dev_pod_identity_role" {
  name               = "eks-customers-dev-pod-identity-role"
  assume_role_policy = data.aws_iam_policy_document.trust_policy_pod_identity.json
}

resource "aws_iam_role_policy" "sm_access_policy_customers_dev_identity_pod" {
  name = "sm-access-policy-customers-dev-identity-pod-policy"
  role = aws_iam_role.eks_customers_dev_pod_identity_role.name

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

# customers service prod
resource "aws_iam_role" "eks_customers_prod_pod_identity_role" {
  name               = "eks-customers-prod-pod-identity-role"
  assume_role_policy = data.aws_iam_policy_document.trust_policy_pod_identity.json
}

resource "aws_iam_role_policy" "sm_access_policy_customers_prod_identity_pod" {
  name = "sm-access-policy-customers-dev-identity-pod-policy"
  role = aws_iam_role.eks_customers_prod_pod_identity_role.name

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
  name = "lambda-role-cw-policy"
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
  name = "sm-access-policy-lambda-exec-role"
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
