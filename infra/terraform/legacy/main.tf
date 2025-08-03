module "vpc" {
  source                   = "./modules/vpc"
  project_id               = var.project_id
  availability_zones       = [format("%sa", var.aws_region), format("%sb", var.aws_region)]
  vpc_cidr                 = "10.0.0.0/16"
  public_subnet_cidrs      = ["10.0.1.0/24", "10.0.2.0/24"]
  private_app_subnet_cidrs = ["10.0.5.0/24", "10.0.6.0/24"]
  private_db_subnet_cidrs  = ["10.0.7.0/24", "10.0.8.0/24"]
}

module "iam" {
  source     = "./modules/iam"
  project_id = var.project_id
}

module "random_ecommerce_aurora_password" {
  source = "./modules/genpassword"
}

module "aurora_ecommerce" {
  source               = "./modules/aurora"
  project_id           = var.project_id
  cluster_identifier   = "ecommerce-cluster"
  database_name        = "ecommerce"
  availability_zones   = [format("%sa", var.aws_region), format("%sb", var.aws_region)]
  db_main_password     = module.random_ecommerce_aurora_password.random_password
  db_subnet_group_name = module.vpc.db_subnet_group_name
  db_security_group    = module.vpc.db_security_group

  depends_on = [
    module.random_ecommerce_aurora_password
  ]
}

module "secrets_manager_ecommerce_db" {
  source           = "./modules/secretsmanager"
  project_id       = var.project_id
  secret_name      = "ecommerce-db-credentials"
  endpoint         = module.aurora_ecommerce.endpoint
  port             = module.aurora_ecommerce.port
  database         = "ecommerce"
  engine           = "aurora-mysql"
  main_username    = module.aurora_ecommerce.main_username
  db_main_password = module.random_ecommerce_aurora_password.random_password

  depends_on = [
    module.aurora_ecommerce
  ]
}

module "random_suffix_for_s3_bucket" {
  source = "./modules/genstring"
}

module "s3_app_bucket" {
  source             = "./modules/s3"
  project_id         = var.project_id
  bucket_name        = "app-bucket"
  s3_object_name     = "ecommerce.zip"
  random_suffix_name = module.random_suffix_for_s3_bucket.random_suffix

  depends_on = [
    module.random_suffix_for_s3_bucket
  ]
}

module "lambda_provision_legacy_db" {
  source           = "./modules/lambda"
  project_id       = var.project_id
  function_name    = "legacy-db-provisioner"
  runtime          = "python3.9"
  lambda_exec_role = module.iam.lambda_exec_role
  private_subnets  = module.vpc.private_app_subnet
  lambda_sg        = module.vpc.lambda_security_group
  lambda_filename  = "legacy-db-provisioner-lambda.zip"
  sm_secret_name   = module.secrets_manager_ecommerce_db.sm_secret_name

  depends_on = [
    module.vpc,
    module.iam,
    module.secrets_manager_ecommerce_db
  ]
}

module "ec2_ecommerce_app" {
  source                 = "./modules/ec2"
  project_id             = var.project_id
  app_name               = "app"
  is_graviton            = var.is_graviton
  ec2_security_group     = module.vpc.ec2_security_group
  ec2_private_app_subnet = tolist(module.vpc.private_app_subnet)[0]
  ec2_instance_profile   = module.iam.ec2-inst-profile
  ec2_userdata_folder    = "ec2-legacy"
  ec2_userdata_file      = "userdata.sh"
  s3_bucket_uri          = module.s3_app_bucket.object_s3_uri
  sm_creds_name          = module.secrets_manager_ecommerce_db.sm_secret_name

  depends_on = [
    module.vpc,
    module.iam,
    module.s3_app_bucket,
    module.lambda_provision_legacy_db
  ]
}

module "alb_ecommerce_app" {
  source             = "./modules/alb"
  project_id         = var.project_id
  alb_name           = "app-lb"
  ec2_security_group = module.vpc.alb_security_group
  vpc_id             = module.vpc.vpc_id
  public_subnets     = module.vpc.public_app_subnet
  alb_tg_path        = "/ecommerce/health"
  alb_tg_port        = 2000
  ec2_instance_id    = module.ec2_ecommerce_app.ec2_instance_id

  depends_on = [
    module.ec2_ecommerce_app
  ]
}
