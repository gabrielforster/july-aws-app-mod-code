resource "aws_dynamodb_table" "ddb_table" {
  name           = format("%s-%s", var.project_id, var.table_name)
  billing_mode   = "PROVISIONED"
  read_capacity  = 20
  write_capacity = 20
  hash_key       = "pk"
  range_key      = "sk"

  attribute {
    name = "pk"
    type = "S"
  }

  attribute {
    name = "sk"
    type = "S"
  }

  attribute {
    name = "gsi1-pk"
    type = "S"
  }

  attribute {
    name = "gsi1-sk"
    type = "S"
  }

  global_secondary_index {
    name            = format("%s-%s-gsi1", var.project_id, var.table_name)
    hash_key        = "gsi1-pk"
    range_key       = "gsi1-sk"
    write_capacity  = 20
    read_capacity   = 20
    projection_type = "ALL"
  }

  tags = {
    Name = format("%s-%s", var.project_id, var.table_name)
  }
}
