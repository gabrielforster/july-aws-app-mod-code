#!/bin/bash

TIMEFORMAT='=> Cleaning up containers done in %0lR'

time {  
  AWS_REGION=$(aws ec2 describe-availability-zones --output text --query 'AvailabilityZones[0].[RegionName]')
  ORDERS_SVC="orders"
  SHIPMENTS_SVC="shipments"
  PAYMENTS_SVC="payments"
  CUSTOMERS_SVC="customers"

  echo -e "=> Cleaning up local Docker environment..."

  docker system prune -a -f

  echo -e "=> Cleaning up orders images on ECR..."

  aws ecr batch-delete-image --region $AWS_REGION \
    --repository-name $ORDERS_SVC \
    --image-ids "$(aws ecr list-images --region $AWS_REGION --repository-name $ORDERS_SVC --query 'imageIds[*]' --output json
  )" || true

  echo -e "=> Cleaning up shipments images on ECR..."

  aws ecr batch-delete-image --region $AWS_REGION \
    --repository-name $SHIPMENTS_SVC \
    --image-ids "$(aws ecr list-images --region $AWS_REGION --repository-name $SHIPMENTS_SVC --query 'imageIds[*]' --output json
  )" || true

  echo -e "=> Cleaning up payments images on ECR..."

  aws ecr batch-delete-image --region $AWS_REGION \
    --repository-name $PAYMENTS_SVC \
    --image-ids "$(aws ecr list-images --region $AWS_REGION --repository-name $PAYMENTS_SVC --query 'imageIds[*]' --output json
  )" || true  

  echo -e "=> Cleaning up customers images on ECR..."

  aws ecr batch-delete-image --region $AWS_REGION \
    --repository-name $CUSTOMERS_SVC \
    --image-ids "$(aws ecr list-images --region $AWS_REGION --repository-name $CUSTOMERS_SVC --query 'imageIds[*]' --output json
  )" || true
}
