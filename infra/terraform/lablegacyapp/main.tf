module "s3_app_object" {
  source         = "./modules/s3"
  bucket_id      = var.bucket_id
  s3_object_name = "ecommerce.zip"
}

module "ec2_ecommerce_app" {
  source                 = "./modules/ec2"
  project_id             = var.project_id
  app_name               = "app"
  is_graviton            = var.is_graviton
  ec2_security_group     = var.ec2_security_group
  ec2_private_app_subnet = var.ec2_private_subnet
  ec2_instance_profile   = var.iam_ec2_inst_profile
  ec2_userdata_folder    = "ec2-legacy"
  ec2_userdata_file      = "userdata.sh"
  s3_bucket_uri          = module.s3_app_object.object_s3_uri
  sm_creds_name          = var.sm_secret_name

  depends_on = [
    module.s3_app_object
  ]
}

module "alb_ecommerce_app" {
  source          = "./modules/alb"
  project_id      = var.project_id
  vpc_id          = var.vpc_id
  alb_tg_path     = "/ecommerce/health"
  alb_tg_port     = 2000
  alb_arn         = var.alb_arn
  ec2_instance_id = module.ec2_ecommerce_app.ec2_instance_id

  depends_on = [
    module.ec2_ecommerce_app
  ]
}
