output "ddb_table_name" {
  description = "name of DDb table"
  value       = aws_dynamodb_table.ddb_table.name
}
