resource "aws_secretsmanager_secret" "sm_secret_password" {
  name                           = format("%s-%s", var.project_id, var.secret_name)
  force_overwrite_replica_secret = true
  recovery_window_in_days        = 0
}

resource "aws_secretsmanager_secret_version" "sm_secret_password_version" {
  secret_id     = aws_secretsmanager_secret.sm_secret_password.id
  secret_string = <<EOF
{
  "username": "${var.main_username}",
  "password": "${var.db_main_password}",
  "engine": "${var.engine}",
  "host": "${var.endpoint}",
  "port": ${var.port},
  "database": "${var.database}"
}
EOF
}
