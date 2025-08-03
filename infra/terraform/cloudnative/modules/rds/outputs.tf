output "main_username" {
  description = "username for rds instance"
  value       = aws_db_instance.rds_instance.username
}

output "endpoint" {
  description = "endpoint for rds instance"
  value       = aws_db_instance.rds_instance.address
}

output "port" {
  description = "port for rds instance"
  value       = aws_db_instance.rds_instance.port
}
