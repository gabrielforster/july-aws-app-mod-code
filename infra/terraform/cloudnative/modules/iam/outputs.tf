output "eks_cluster_role" {
  description = "The ARN for the EKS cluster role"
  value       = aws_iam_role.eks_cluster_role.arn
}

output "eks_node_group_role" {
  description = "The ARN for the EKS node group role"
  value       = aws_iam_role.eks_node_group_role.arn
}

output "eks_orders_dev_pod_identity_role" {
  description = "The ARN for the Orders Dev Pod identity role"
  value       = aws_iam_role.eks_orders_dev_pod_identity_role.arn
}

output "eks_orders_prod_pod_identity_role" {
  description = "The ARN for the Orders Prod Pod identity role"
  value       = aws_iam_role.eks_orders_prod_pod_identity_role.arn
}

output "eks_payments_dev_pod_identity_role" {
  description = "The ARN for the Payments Dev Pod identity role"
  value       = aws_iam_role.eks_payments_dev_pod_identity_role.arn
}

output "eks_payments_prod_pod_identity_role" {
  description = "The ARN for the Payments Prod Pod identity role"
  value       = aws_iam_role.eks_payments_prod_pod_identity_role.arn
}

output "eks_shipments_dev_pod_identity_role" {
  description = "The ARN for the Shipments Dev Pod identity role"
  value       = aws_iam_role.eks_shipments_dev_pod_identity_role.arn
}

output "eks_shipments_prod_pod_identity_role" {
  description = "The ARN for the Shipments Prod Pod identity role"
  value       = aws_iam_role.eks_shipments_prod_pod_identity_role.arn
}

output "eks_customers_dev_pod_identity_role" {
  description = "The ARN for the Customers Dev Pod identity role"
  value       = aws_iam_role.eks_customers_dev_pod_identity_role.arn
}

output "eks_customers_prod_pod_identity_role" {
  description = "The ARN for the Customers Prod Pod identity role"
  value       = aws_iam_role.eks_customers_prod_pod_identity_role.arn
}

output "lambda_exec_role" {
  description = "The ARN for the lambda role"
  value       = aws_iam_role.lambda_exec_role.arn
}
