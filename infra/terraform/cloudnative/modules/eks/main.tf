resource "aws_eks_cluster" "eks_cluster" {
  name     = var.cluster_name
  role_arn = var.eks_cluster_role

  vpc_config {
    subnet_ids = setunion(
      var.public_subnets,
      var.private_subnets
    )
  }
}

resource "aws_eks_node_group" "managed_node_ec2" {
  cluster_name    = aws_eks_cluster.eks_cluster.name
  node_group_name = "managed-node-ec2"
  node_role_arn   = var.eks_node_group_role
  subnet_ids      = var.private_subnets

  instance_types = [var.ng_graviton ? "m6g.xlarge" : "m5.xlarge"]
  ami_type       = var.ng_graviton ? "AL2023_ARM_64_STANDARD" : "AL2023_x86_64_STANDARD"

  scaling_config {
    desired_size = 3
    max_size     = 5
    min_size     = 3
  }
}

resource "aws_security_group_rule" "db_sg_rule_app_sg" {
  type                     = "ingress"
  from_port                = 3306
  to_port                  = 3306
  protocol                 = "tcp"
  source_security_group_id = aws_eks_cluster.eks_cluster.vpc_config[0].cluster_security_group_id
  security_group_id        = var.db_security_group

  depends_on = [
    aws_eks_node_group.managed_node_ec2
  ]
}

resource "aws_security_group_rule" "doc_db_sg_rule_app_sg" {
  type                     = "ingress"
  from_port                = 27017
  to_port                  = 27017
  protocol                 = "tcp"
  source_security_group_id = aws_eks_cluster.eks_cluster.vpc_config[0].cluster_security_group_id
  security_group_id        = var.db_security_group

  depends_on = [
    aws_eks_node_group.managed_node_ec2
  ]
}

resource "aws_eks_addon" "add_on_pod_identity" {
  cluster_name = var.cluster_name
  addon_name   = "eks-pod-identity-agent"

  depends_on = [
    aws_eks_node_group.managed_node_ec2
  ]
}

resource "aws_eks_addon" "add_on_cw_insights" {
  cluster_name = var.cluster_name
  addon_name   = "amazon-cloudwatch-observability"

  depends_on = [
    aws_eks_node_group.managed_node_ec2
  ]
}

resource "aws_eks_pod_identity_association" "orders_dev_pod_identity_association" {
  cluster_name    = var.cluster_name
  namespace       = var.ecommerce_dev_namespace
  service_account = var.orders_sa
  role_arn        = var.eks_orders_dev_pod_identity_role

  depends_on = [
    aws_eks_addon.add_on_pod_identity
  ]
}

resource "aws_eks_pod_identity_association" "payments_dev_pod_identity_association" {
  cluster_name    = var.cluster_name
  namespace       = var.ecommerce_dev_namespace
  service_account = var.payments_sa
  role_arn        = var.eks_payments_dev_pod_identity_role

  depends_on = [
    aws_eks_addon.add_on_pod_identity
  ]
}

resource "aws_eks_pod_identity_association" "shipments_dev_pod_identity_association" {
  cluster_name    = var.cluster_name
  namespace       = var.ecommerce_dev_namespace
  service_account = var.shipments_sa
  role_arn        = var.eks_shipments_dev_pod_identity_role

  depends_on = [
    aws_eks_addon.add_on_pod_identity
  ]
}

resource "aws_eks_pod_identity_association" "customers_dev_pod_identity_association" {
  cluster_name    = var.cluster_name
  namespace       = var.ecommerce_dev_namespace
  service_account = var.customers_sa
  role_arn        = var.eks_customers_dev_pod_identity_role

  depends_on = [
    aws_eks_addon.add_on_pod_identity
  ]
}

resource "aws_eks_pod_identity_association" "orders_prod_pod_identity_association" {
  cluster_name    = var.cluster_name
  namespace       = var.ecommerce_prod_namespace
  service_account = var.orders_sa
  role_arn        = var.eks_orders_prod_pod_identity_role

  depends_on = [
    aws_eks_addon.add_on_pod_identity
  ]
}

resource "aws_eks_pod_identity_association" "payments_prod_pod_identity_association" {
  cluster_name    = var.cluster_name
  namespace       = var.ecommerce_prod_namespace
  service_account = var.payments_sa
  role_arn        = var.eks_payments_prod_pod_identity_role

  depends_on = [
    aws_eks_addon.add_on_pod_identity
  ]
}

resource "aws_eks_pod_identity_association" "shipments_prod_pod_identity_association" {
  cluster_name    = var.cluster_name
  namespace       = var.ecommerce_prod_namespace
  service_account = var.shipments_sa
  role_arn        = var.eks_shipments_prod_pod_identity_role

  depends_on = [
    aws_eks_addon.add_on_pod_identity
  ]
}

resource "aws_eks_pod_identity_association" "customers_prod_pod_identity_association" {
  cluster_name    = var.cluster_name
  namespace       = var.ecommerce_prod_namespace
  service_account = var.customers_sa
  role_arn        = var.eks_customers_prod_pod_identity_role

  depends_on = [
    aws_eks_addon.add_on_pod_identity
  ]
}

data "tls_certificate" "eks_tls_cert" {
  url = aws_eks_cluster.eks_cluster.identity[0].oidc[0].issuer
}

resource "aws_iam_openid_connect_provider" "iam_oidc_provider" {
  client_id_list  = ["sts.amazonaws.com"]
  thumbprint_list = [data.tls_certificate.eks_tls_cert.certificates[0].sha1_fingerprint]
  url             = aws_eks_cluster.eks_cluster.identity[0].oidc[0].issuer
}
