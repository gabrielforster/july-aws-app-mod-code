#!/bin/bash

TIMEFORMAT='=> Logging into ECR done in %0lR'

time {
  echo -e "=> Defining env vars..."

  AWS_REGION=$(aws ec2 describe-availability-zones --output text --query 'AvailabilityZones[0].[RegionName]')
  AWS_ACCOUNT_ID=$(aws sts get-caller-identity --output text --query 'Account')
  ECR_REGISTRY="${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com"

  echo -e "AWS REGION is ${AWS_REGION}"
  echo -e "AWS ACCOUNT is ${AWS_ACCOUNT_ID}"
  echo -e "ECR REGISTRY is ${ECR_REGISTRY}"

  echo -e "=> Logging into ECR..."

  aws ecr get-login-password --region $AWS_REGION | docker login --username AWS --password-stdin $ECR_REGISTRY
}
