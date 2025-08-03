#!/bin/bash

TIMEFORMAT='=> Bootstraping legacy lab preparation deployment done in %0lR'

time {
  echo -e "Starting Legacy app build"

  echo -e "Starting legacy architecture provisioning"
  
  cd lablegacyprep

  terraform init
  terraform apply -var-file legacy.tfvars -auto-approve

  echo -e "Legacy architecture provisioned successfully"

  echo -e "Creating tfvars file for legacy app module..."

  PROJECT_ID_LEGACY="appmod-ecommerce-legacy"
  AWS_REGION=$(aws ec2 describe-availability-zones --output text --query 'AvailabilityZones[0].[RegionName]')
  IS_GRAVITON=false
  BUCKET_ID=$(terraform output -raw s3_bucket_id)
  BUCKET_ARN=$(terraform output -raw s3_bucket_arn)
  VPC_ID=$(terraform output -raw vpc_id)
  EC2_SG=$(terraform output -raw vpc_ec2_sg)
  EC2_PRIVATE_SUB=$(terraform output -raw vpc_ec2_private_subnet)
  IAM_INST_PROFILE=$(terraform output -raw iam_ec2_inst_profile)
  SM_SECRET_NAME=$(terraform output -raw sm_db_secret_name)
  ALB_ARN=$(terraform output -raw alb_arn)

  cd ../

  sed -e " \
  s|@PROJECT_ID@|${PROJECT_ID_LEGACY}|g; \
  s|@AWS_REGION@|${AWS_REGION}|g; \
  s|@IS_GRAVITON@|${IS_GRAVITON}|g; \
  s|@BUCKET_ID@|${BUCKET_ID}|g; \
  s|@BUCKET_ARN@|${BUCKET_ARN}|g; \
  s|@VPC_ID@|${VPC_ID}|g; \
  s|@EC2_SG@|${EC2_SG}|g; \
  s|@EC2_PRIVATE_SUB@|${EC2_PRIVATE_SUB}|g; \
  s|@IAM_INST_PROFILE@|${IAM_INST_PROFILE}|g; \
  s|@SM_SECRET_NAME@|${SM_SECRET_NAME}|g; \
  s|@ALB_ARN@|${ALB_ARN}|g;" \
  templates/legacyapp.tfvars.template > lablegacyapp/legacyapp.tfvars

  echo -e "Creating swagger specification for the APIs..."
  sleep 3

  ALB_DNS=$(aws elbv2 describe-load-balancers --query 'LoadBalancers[?starts_with(LoadBalancerName, `appmod-ecommerce`) == `true`]' | jq -r '.[0].DNSName')
  echo -e "External ALB DNS is ${ALB_DNS}"

  sed -e " \
  s|@ALB_DNS@|${ALB_DNS}|g;" \
  templates/amj-prod-swagger-apigtw.json.template > ../../monolithic/ecommerce/amj-prod-swagger-apigtw.json 
}
