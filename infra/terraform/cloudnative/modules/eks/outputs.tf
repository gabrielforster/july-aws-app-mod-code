output "eks_cluster_name" {
  value = aws_eks_cluster.eks_cluster.name
}

output "eks_oidc_url" {
  value = aws_iam_openid_connect_provider.iam_oidc_provider.url
}

output "eks_oidc_arn" {
  value = aws_iam_openid_connect_provider.iam_oidc_provider.arn
}

output "eks_cluster_id" {
  value = aws_eks_cluster.eks_cluster.id
}

output "eks_cluster_endpoint" {
  value = aws_eks_cluster.eks_cluster.endpoint
}

output "eks_cluster_ca_cert" {
  value = aws_eks_cluster.eks_cluster.certificate_authority[0].data
}

output "eks_vpc_id" {
  value = aws_eks_cluster.eks_cluster.vpc_config[0].vpc_id
}
