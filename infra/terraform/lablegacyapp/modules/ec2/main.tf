data "aws_ami" "ec2_graviton" {
  most_recent = true
  owners      = ["amazon"]
  filter {
    name   = "architecture"
    values = ["arm64"]
  }
  filter {
    name   = "name"
    values = ["al2023-ami-2023*"]
  }
}

data "aws_ami" "ec2_x86" {
  most_recent = true
  owners      = ["amazon"]
  filter {
    name   = "architecture"
    values = ["x86_64"]
  }
  filter {
    name   = "name"
    values = ["al2023-ami-2023*"]
  }
}

resource "aws_instance" "ec2_instance_app" {
  ami                    = var.is_graviton ? data.aws_ami.ec2_graviton.id : data.aws_ami.ec2_x86.id
  instance_type          = var.is_graviton ? "t4g.large" : "t3.large"
  vpc_security_group_ids = [var.ec2_security_group]
  subnet_id              = var.ec2_private_app_subnet
  iam_instance_profile   = var.ec2_instance_profile

  user_data = templatefile("${path.module}/../../../../utils/${var.ec2_userdata_folder}/${var.ec2_userdata_file}", {
    s3_app_uri    = var.s3_bucket_uri
    sm_creds_name = var.sm_creds_name
  })

  tags = {
    Name = format("%s-%s", var.project_id, var.app_name)
  }

  provisioner "local-exec" {
    command = "aws ec2 wait instance-status-ok --instance-ids ${self.id}"
  }
}
