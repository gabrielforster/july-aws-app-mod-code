output "vpc_id" {
  description = "The id of the VPC"
  value       = aws_vpc.vpc.id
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

output "ec2_security_group" {
  description = "The id of the ec2 sg"
  value       = aws_security_group.ec2_sg.id
}

output "lambda_security_group" {
  description = "The id of the lambda sg"
  value       = aws_security_group.lambda_sg.id
}

output "db_security_group" {
  description = "The id of the db sg"
  value       = aws_security_group.db_sg.id
}

output "alb_security_group" {
  description = "The id of the ec2 sg"
  value       = aws_security_group.alb_sg.id
}
