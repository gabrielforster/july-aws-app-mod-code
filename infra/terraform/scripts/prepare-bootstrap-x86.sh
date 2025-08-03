#!/bin/bash

TIMEFORMAT='=> Setup bootstraping done in %0lR'

time {
  echo -e "Creating tfvars files for all Terraform modules"

  PROJECT_ID_LEGACY="appmod-ecommerce-legacy"
  PROJECT_ID_CNATIVE="appmod-ecommerce-cloudnative"
  PROJECT_ID_FRONTEND="appmod-ecommerce-frontend"
  AWS_REGION=$(aws ec2 describe-availability-zones --output text --query 'AvailabilityZones[0].[RegionName]')
  IS_GRAVITON=false

  echo -e "REGION is ${AWS_REGION}"

  echo -e "Creating tfvars file for legacy module..."

  sed -e " \
  s|@PROJECT_ID@|${PROJECT_ID_LEGACY}|g; \
  s|@AWS_REGION@|${AWS_REGION}|g; \
  s|@IS_GRAVITON@|${IS_GRAVITON}|g;" \
  templates/legacy.tfvars.template > legacy/legacy.tfvars

  echo -e "Creating tfvars file for legacy lab preparation module..."

  sed -e " \
  s|@PROJECT_ID@|${PROJECT_ID_LEGACY}|g; \
  s|@AWS_REGION@|${AWS_REGION}|g; \
  s|@IS_GRAVITON@|${IS_GRAVITON}|g;" \
  templates/legacy.tfvars.template > lablegacyprep/legacy.tfvars

  echo -e "Creating tfvars file for cloud native module..."

  sed -e " \
  s|@PROJECT_ID@|${PROJECT_ID_CNATIVE}|g; \
  s|@AWS_REGION@|${AWS_REGION}|g; \
  s|@IS_GRAVITON@|${IS_GRAVITON}|g;" \
  templates/cloudnative.tfvars.template > cloudnative/cloudnative.tfvars

  echo -e "Creating tfvars file for frontend module..."
  
  sed -e " \
  s|@PROJECT_ID@|${PROJECT_ID_FRONTEND}|g; \
  s|@AWS_REGION@|${AWS_REGION}|g;" \
  templates/frontend.tfvars.template > frontend/frontend.tfvars
  
  echo -e "tfvars files created for all Terraform modules successfully"
}