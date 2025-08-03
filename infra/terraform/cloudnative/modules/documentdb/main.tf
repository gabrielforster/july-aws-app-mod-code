resource "aws_docdb_cluster_parameter_group" "docdb_param_group" {
  family = "docdb5.0"
  name   = format("%s-param-group", var.cluster_identifier)

  parameter {
    name  = "tls"
    value = "disabled"
  }
}

resource "aws_docdb_cluster" "docdb_cluster" {
  cluster_identifier              = var.cluster_identifier
  engine_version                  = "5.0.0"
  master_username                 = "docdbadmin"
  master_password                 = var.db_main_password
  skip_final_snapshot             = true
  db_subnet_group_name            = var.db_subnet_group_name
  vpc_security_group_ids          = [var.db_security_group]
  db_cluster_parameter_group_name = aws_docdb_cluster_parameter_group.docdb_param_group.name
}

resource "aws_docdb_cluster_instance" "docdb_cluster_instance" {
  count              = 2
  identifier         = format("%s-instance-%s", var.instance_identifier, count.index)
  cluster_identifier = aws_docdb_cluster.docdb_cluster.id
  instance_class     = "db.t3.medium"
}
