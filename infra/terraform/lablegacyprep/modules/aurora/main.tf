resource "aws_rds_cluster" "aurora_cluster" {
  cluster_identifier     = format("%s-%s", var.project_id, var.cluster_identifier)
  engine                 = "aurora-mysql"
  engine_version         = "8.0.mysql_aurora.3.04.1"
  availability_zones     = var.availability_zones
  database_name          = var.database_name
  master_username        = "admin"
  master_password        = var.db_main_password
  db_subnet_group_name   = var.db_subnet_group_name
  vpc_security_group_ids = [var.db_security_group]
  deletion_protection    = false
  skip_final_snapshot    = true
}

resource "aws_rds_cluster_instance" "aurora_instance" {
  count              = 1
  cluster_identifier = aws_rds_cluster.aurora_cluster.id
  identifier         = format("%s-%s-%s", var.project_id, var.cluster_identifier, count.index)
  instance_class     = "db.t3.medium"
  engine             = aws_rds_cluster.aurora_cluster.engine
  engine_version     = aws_rds_cluster.aurora_cluster.engine_version
}
