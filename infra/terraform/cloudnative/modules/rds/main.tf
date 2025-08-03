resource "aws_db_instance" "rds_instance" {
  identifier             = var.instance_identifier
  engine                 = "mysql"
  engine_version         = "8.0"
  db_name                = var.database_name
  allocated_storage      = 10
  instance_class         = "db.t3.medium"
  username               = "admin"
  password               = var.db_main_password
  db_subnet_group_name   = var.db_subnet_group_name
  vpc_security_group_ids = [var.db_security_group]
  skip_final_snapshot    = true
  deletion_protection    = false
}



