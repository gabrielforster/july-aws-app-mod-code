output "s3_bucket_id" {
  value = module.s3_app_bucket.bucket_id
}

output "s3_bucket_arn" {
  value = module.s3_app_bucket.bucket_arn
}

output "vpc_id" {
  value = module.vpc.vpc_id
}

output "vpc_ec2_sg" {
  value = module.vpc.ec2_security_group
}

output "vpc_ec2_private_subnet" {
  value = tolist(module.vpc.private_app_subnet)[0]
}

output "iam_ec2_inst_profile" {
  value = module.iam.ec2-inst-profile
}

output "sm_db_secret_name" {
  value = module.secrets_manager_ecommerce_db.sm_secret_name
}

output "alb_arn" {
  value = module.alb_ecommerce_app.alb_arn
}

output "alb_dns" {
  value = module.alb_ecommerce_app.dns_name
}
