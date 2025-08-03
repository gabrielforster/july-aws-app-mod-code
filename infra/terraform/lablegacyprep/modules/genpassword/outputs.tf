output "random_password" {
  description = "A random generated password"
  value       = random_password.random_password.result
}
