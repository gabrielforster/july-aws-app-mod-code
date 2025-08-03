output "main_username" {
  description = "username for aurora cluster"
  value       = aws_rds_cluster.aurora_cluster.master_username
}

output "endpoint" {
  description = "endpoint for aurora cluster"
  value       = aws_rds_cluster.aurora_cluster.endpoint
}

output "port" {
  description = "port for aurora cluster"
  value       = aws_rds_cluster.aurora_cluster.port
}
