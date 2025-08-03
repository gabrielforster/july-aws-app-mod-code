output "main_username" {
  description = "username for DocumentDB instance"
  value       = aws_docdb_cluster.docdb_cluster.master_username
}

output "endpoint" {
  description = "endpoint for DocumentDB instance"
  value       = aws_docdb_cluster.docdb_cluster.endpoint
}

output "port" {
  description = "port for DocumentDB instance"
  value       = aws_docdb_cluster.docdb_cluster.port
}
