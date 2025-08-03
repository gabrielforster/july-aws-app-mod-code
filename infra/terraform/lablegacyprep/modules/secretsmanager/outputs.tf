
output "sm_secret_name" {
  description = "The name of the secret"
  value       = aws_secretsmanager_secret.sm_secret_password.name
}
