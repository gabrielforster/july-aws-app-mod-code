module "iam" {
  source     = "./modules/iam"
  project_id = var.project_id
}

module "lambda_setup_spa_app" {
  source           = "./modules/lambda"
  project_id       = var.project_id
  function_name    = "setup-spa-app"
  runtime          = "python3.9"
  lambda_exec_role = module.iam.lambda_exec_role
  lambda_filename  = "setup-spa-app-lambda.zip"
  backend_host     = var.backend_dns
  backend_protocol = "http"

  depends_on = [
    module.iam
  ]
}

module "random_suffix_for_s3_bucket" {
  source = "./modules/genstring"

  depends_on = [
    module.lambda_setup_spa_app
  ]
}

locals {
  s3_name = format("%s-%s-%s", var.project_id, "spa-bucket", module.random_suffix_for_s3_bucket.random_suffix)
}

module "s3_spa_bucket" {
  source             = "./modules/s3bucket"
  project_id         = var.project_id
  bucket_name        = local.s3_name
  random_suffix_name = module.random_suffix_for_s3_bucket.random_suffix

  depends_on = [
    module.random_suffix_for_s3_bucket
  ]
}

module "s3_spa_bucket_notification" {
  source              = "./modules/s3notific"
  bucket_id           = module.s3_spa_bucket.bucket_id
  bucket_arn          = module.s3_spa_bucket.bucket_arn
  lambda_function_arn = module.lambda_setup_spa_app.function_arn

  depends_on = [
    module.s3_spa_bucket
  ]
}

module "s3_spa_object" {
  source         = "./modules/s3obj"
  bucket_id      = module.s3_spa_bucket.bucket_id
  s3_object_name = "ecommerce-frontend.zip"

  depends_on = [
    module.s3_spa_bucket_notification
  ]
}

module "cf_spa" {
  source        = "./modules/cloudfront"
  project_id    = var.project_id
  aws_region    = var.aws_region
  bucket_name   = local.s3_name
  bucket_domain = module.s3_spa_bucket.bucket_regional_domain_name

  depends_on = [
    module.s3_spa_object
  ]
}

module "s3_bucket_policy_cf" {
  source     = "./modules/s3bucketpolicy"
  bucket_id  = module.s3_spa_bucket.bucket_id
  bucket_arn = module.s3_spa_bucket.bucket_arn
  cf_arn     = module.cf_spa.cf_arn

  depends_on = [
    module.cf_spa
  ]
}
