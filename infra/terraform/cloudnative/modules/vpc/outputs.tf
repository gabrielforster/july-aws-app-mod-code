output "vpc_id" {
  description = "The id of the VPC"
  value       = aws_vpc.vpc.id
}

output "private_app_eks_cp_subnet" {
  description = "The id of the EKS control plane private subnet"
  value       = aws_subnet.private_app_eks_cp.*.id
}

output "public_app_subnet" {
  description = "The id of the public subnets"
  value       = aws_subnet.public.*.id
}

output "private_app_subnet" {
  description = "The id of the private subnets"
  value       = aws_subnet.private_app.*.id
}

output "db_subnet_group_name" {
  description = "The id of the public subnets for RDS"
  value       = aws_db_subnet_group.private_db_subnet_group.name
}

output "doc_db_subnet_group_name" {
  description = "The id of the public subnets for DocumentDB"
  value       = aws_docdb_subnet_group.private_doc_db_subnet_group.name
}

output "db_security_group" {
  description = "The id of the db sg"
  value       = aws_security_group.db_sg.id
}

output "lambda_security_group" {
  description = "The id of the lambda sg"
  value       = aws_security_group.lambda_sg.id
}
