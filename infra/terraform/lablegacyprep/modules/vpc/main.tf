# VPC

resource "aws_vpc" "vpc" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = format("%s-vpc", var.project_id)
  }
}

# Subnets

resource "aws_subnet" "public" {
  vpc_id                  = aws_vpc.vpc.id
  count                   = length(var.public_subnet_cidrs)
  cidr_block              = element(var.public_subnet_cidrs, count.index)
  availability_zone       = element(var.availability_zones, count.index)
  map_public_ip_on_launch = true

  tags = merge(
    {
      Name    = format("%s-public-subnet-%s", var.project_id, element(var.availability_zones, count.index))
      Network = "public"
    }
  )
}

resource "aws_subnet" "private_app" {
  vpc_id            = aws_vpc.vpc.id
  count             = length(var.private_app_subnet_cidrs)
  cidr_block        = element(var.private_app_subnet_cidrs, count.index)
  availability_zone = element(var.availability_zones, count.index)

  tags = merge(
    {
      Name    = format("%s-private-app-subnet-%s", var.project_id, element(var.availability_zones, count.index))
      Network = "private"
    }
  )
}

resource "aws_subnet" "private_db" {
  vpc_id            = aws_vpc.vpc.id
  count             = length(var.private_db_subnet_cidrs)
  cidr_block        = element(var.private_db_subnet_cidrs, count.index)
  availability_zone = element(var.availability_zones, count.index)

  tags = {
    Name    = format("%s-private-db-subnet-%s", var.project_id, element(var.availability_zones, count.index))
    Network = "private"
  }
}

resource "aws_db_subnet_group" "private_db_subnet_group" {
  name       = format("%s-private-db-subnet-group", var.project_id)
  subnet_ids = flatten(aws_subnet.private_db.*.id)

  tags = {
    Name    = format("%s-private-db-subnet-group", var.project_id)
    VPC     = format("%s-vpc", var.project_id)
    Network = "private"
  }
}

# EIP

resource "aws_eip" "nat_gateway_eip" {
  for_each = { for idx, val in aws_subnet.public : idx => val }

  tags = {
    Name = format("%s-eip-nat-gtw-%s", var.project_id, var.availability_zones[each.key])
  }

  depends_on = [
    aws_internet_gateway.igw
  ]
}

# Gateways

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.vpc.id

  tags = {
    Name    = format("%s-igw", var.project_id)
    Network = "public"
  }
}

resource "aws_nat_gateway" "nat_gtw" {
  for_each      = { for idx, val in aws_subnet.public : idx => val }
  subnet_id     = aws_subnet.public[each.key].id
  allocation_id = aws_eip.nat_gateway_eip[each.key].id

  tags = {
    Name    = format("%s-nat-gtw-%s", var.project_id, var.availability_zones[each.key])
    Network = "public"
  }

  depends_on = [
    aws_eip.nat_gateway_eip
  ]
}

# Route tables

resource "aws_default_route_table" "default_rt" {
  default_route_table_id = aws_vpc.vpc.default_route_table_id

  tags = {
    Name = format("%s-default-rt", var.project_id)
  }
}

resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.vpc.id

  tags = {
    Name = format("%s-public-rt", var.project_id)
    Tier = "public"
  }
}

resource "aws_route" "public_route" {
  route_table_id         = aws_route_table.public_rt.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.igw.id
}

resource "aws_route_table_association" "public_rt_association" {
  count          = length(var.public_subnet_cidrs)
  subnet_id      = element(aws_subnet.public.*.id, count.index)
  route_table_id = aws_route_table.public_rt.id
}

resource "aws_route_table" "private_rt" {
  for_each = { for idx, val in aws_nat_gateway.nat_gtw : idx => val }
  vpc_id   = aws_vpc.vpc.id

  tags = {
    Name = format("%s-private-rt-%s", var.project_id, var.availability_zones[each.key])
    Tier = "private"
  }
}

resource "aws_route" "private_route" {
  for_each = { for idx, val in aws_route_table.private_rt : idx => val }

  route_table_id         = aws_route_table.private_rt[each.key].id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_nat_gateway.nat_gtw[each.key].id
}

resource "aws_route_table_association" "private_rt_association_app" {
  for_each = { for idx, val in aws_route_table.private_rt : idx => val }

  route_table_id = aws_route_table.private_rt[each.key].id
  subnet_id      = aws_subnet.private_app[each.key].id
}

resource "aws_route_table_association" "private_rt_association_db" {
  for_each = { for idx, val in aws_route_table.private_rt : idx => val }

  route_table_id = aws_route_table.private_rt[each.key].id
  subnet_id      = aws_subnet.private_db[each.key].id
}

# Security groups

resource "aws_security_group" "db_sg" {
  vpc_id      = aws_vpc.vpc.id
  name        = format("%s-db-sg", var.project_id)
  description = "SG for the database tier"

  tags = {
    Name = format("%s-db-sg", var.project_id)
  }
}

resource "aws_security_group" "lambda_sg" {
  vpc_id      = aws_vpc.vpc.id
  name        = format("%s-lambda-sg", var.project_id)
  description = "SG for the lambda residing within the VPC"

  tags = {
    Name = format("%s-lambda-sg", var.project_id)
  }
}

resource "aws_security_group_rule" "lambda_sg_default_rule_ingress" {
  type              = "ingress"
  from_port         = 0
  to_port           = 0
  protocol          = -1
  self              = true
  security_group_id = aws_security_group.lambda_sg.id

  depends_on = [
    aws_security_group.lambda_sg
  ]
}

resource "aws_security_group_rule" "lambda_sg_default_rule_egress" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = -1
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.lambda_sg.id

  depends_on = [
    aws_security_group.lambda_sg
  ]
}

resource "aws_security_group_rule" "db_sg_rule_lambda_sg" {
  type                     = "ingress"
  from_port                = 3306
  to_port                  = 3306
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.lambda_sg.id
  security_group_id        = aws_security_group.db_sg.id

  depends_on = [
    aws_security_group.lambda_sg
  ]
}

resource "aws_security_group" "ec2_sg" {
  vpc_id      = aws_vpc.vpc.id
  name        = format("%s-ec2-sg", var.project_id)
  description = "SG for the EC2 residing within the VPC"

  tags = {
    Name = format("%s-ec2-sg", var.project_id)
  }
}

resource "aws_security_group_rule" "ec2_sg_default_rule_ingress" {
  type              = "ingress"
  from_port         = 0
  to_port           = 0
  protocol          = -1
  self              = true
  security_group_id = aws_security_group.ec2_sg.id

  depends_on = [
    aws_security_group.ec2_sg
  ]
}

resource "aws_security_group_rule" "ec2_sg_default_rule_egress" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = -1
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.ec2_sg.id

  depends_on = [
    aws_security_group.ec2_sg
  ]
}

resource "aws_security_group_rule" "db_sg_rule_ec2_sg" {
  type                     = "ingress"
  from_port                = 3306
  to_port                  = 3306
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.ec2_sg.id
  security_group_id        = aws_security_group.db_sg.id

  depends_on = [
    aws_security_group.ec2_sg
  ]
}

resource "aws_security_group" "alb_sg" {
  vpc_id      = aws_vpc.vpc.id
  name        = format("%s-alb-sg", var.project_id)
  description = "SG for the ALB residing within the VPC"

  tags = {
    Name = format("%s-alb-sg", var.project_id)
  }
}

resource "aws_security_group_rule" "alb_sg_internet_rule_ingress" {
  type              = "ingress"
  from_port         = 80
  to_port           = 80
  protocol          = "tcp"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.alb_sg.id

  depends_on = [
    aws_security_group.alb_sg
  ]
}

resource "aws_security_group_rule" "alb_sg_default_rule_egress" {
  type              = "egress"
  from_port         = 0
  to_port           = 0
  protocol          = -1
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.alb_sg.id

  depends_on = [
    aws_security_group.alb_sg
  ]
}

resource "aws_security_group_rule" "ec2_sg_rule_from_alb_sg" {
  type                     = "ingress"
  from_port                = 2000
  to_port                  = 2000
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.alb_sg.id
  security_group_id        = aws_security_group.ec2_sg.id

  depends_on = [
    aws_security_group.alb_sg
  ]
}
