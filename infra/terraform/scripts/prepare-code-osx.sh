#!/bin/bash

TIMEFORMAT='=> Preparing code done in %0lR'

time {
  echo -e "Setting env vars..."

  CURRENT_AWS_ACCOUNT_ID="767398149839"
  CURRENT_AWS_REGION="us-east-1"

  NEW_AWS_ACCOUNT_ID=$(aws sts get-caller-identity --output text --query 'Account')
  NEW_AWS_REGION=$(aws ec2 describe-availability-zones --output text --query 'AvailabilityZones[0].[RegionName]')

  sed -i '' "s|${CURRENT_AWS_ACCOUNT_ID}|${NEW_AWS_ACCOUNT_ID}|g" ../../microservices/customers/skaffold.yaml
  sed -i '' "s|${CURRENT_AWS_ACCOUNT_ID}|${NEW_AWS_ACCOUNT_ID}|g" ../../microservices/orders/skaffold.yaml
  sed -i '' "s|${CURRENT_AWS_ACCOUNT_ID}|${NEW_AWS_ACCOUNT_ID}|g" ../../microservices/payments/skaffold.yaml
  sed -i '' "s|${CURRENT_AWS_ACCOUNT_ID}|${NEW_AWS_ACCOUNT_ID}|g" ../../microservices/shipments/skaffold.yaml

  sed -i '' "s|${CURRENT_AWS_ACCOUNT_ID}|${NEW_AWS_ACCOUNT_ID}|g" ../microservices/kustomize/overlays/customers/prod/deployment-patch.yaml
  sed -i '' "s|${CURRENT_AWS_ACCOUNT_ID}|${NEW_AWS_ACCOUNT_ID}|g" ../microservices/kustomize/overlays/orders/prod/deployment-patch.yaml
  sed -i '' "s|${CURRENT_AWS_ACCOUNT_ID}|${NEW_AWS_ACCOUNT_ID}|g" ../microservices/kustomize/overlays/payments/prod/deployment-patch.yaml
  sed -i '' "s|${CURRENT_AWS_ACCOUNT_ID}|${NEW_AWS_ACCOUNT_ID}|g" ../microservices/kustomize/overlays/shipments/prod/deployment-patch.yaml
  
  sed -i '' "s|${CURRENT_AWS_ACCOUNT_ID}|${NEW_AWS_ACCOUNT_ID}|g" ../microservices/kustomize/overlays/customers/sandbox/deployment-patch.yaml
  sed -i '' "s|${CURRENT_AWS_ACCOUNT_ID}|${NEW_AWS_ACCOUNT_ID}|g" ../microservices/kustomize/overlays/orders/sandbox/deployment-patch.yaml
  sed -i '' "s|${CURRENT_AWS_ACCOUNT_ID}|${NEW_AWS_ACCOUNT_ID}|g" ../microservices/kustomize/overlays/payments/sandbox/deployment-patch.yaml
  sed -i '' "s|${CURRENT_AWS_ACCOUNT_ID}|${NEW_AWS_ACCOUNT_ID}|g" ../microservices/kustomize/overlays/shipments/sandbox/deployment-patch.yaml

  echo -e "Configuration files adjusted. AWS Account ID: ${NEW_AWS_ACCOUNT_ID}"

  sed -i '' "s|${CURRENT_AWS_REGION}|${NEW_AWS_REGION}|g" ../../microservices/customers/skaffold.yaml
  sed -i '' "s|${CURRENT_AWS_REGION}|${NEW_AWS_REGION}|g" ../../microservices/orders/skaffold.yaml
  sed -i '' "s|${CURRENT_AWS_REGION}|${NEW_AWS_REGION}|g" ../../microservices/payments/skaffold.yaml
  sed -i '' "s|${CURRENT_AWS_REGION}|${NEW_AWS_REGION}|g" ../../microservices/shipments/skaffold.yaml

  sed -i '' "s|${CURRENT_AWS_REGION}|${NEW_AWS_REGION}|g" ../microservices/kustomize/overlays/customers/prod/deployment-patch.yaml
  sed -i '' "s|${CURRENT_AWS_REGION}|${NEW_AWS_REGION}|g" ../microservices/kustomize/overlays/orders/prod/deployment-patch.yaml
  sed -i '' "s|${CURRENT_AWS_REGION}|${NEW_AWS_REGION}|g" ../microservices/kustomize/overlays/payments/prod/deployment-patch.yaml
  sed -i '' "s|${CURRENT_AWS_REGION}|${NEW_AWS_REGION}|g" ../microservices/kustomize/overlays/shipments/prod/deployment-patch.yaml
  
  sed -i '' "s|${CURRENT_AWS_REGION}|${NEW_AWS_REGION}|g" ../microservices/kustomize/overlays/customers/sandbox/deployment-patch.yaml
  sed -i '' "s|${CURRENT_AWS_REGION}|${NEW_AWS_REGION}|g" ../microservices/kustomize/overlays/orders/sandbox/deployment-patch.yaml
  sed -i '' "s|${CURRENT_AWS_REGION}|${NEW_AWS_REGION}|g" ../microservices/kustomize/overlays/payments/sandbox/deployment-patch.yaml
  sed -i '' "s|${CURRENT_AWS_REGION}|${NEW_AWS_REGION}|g" ../microservices/kustomize/overlays/shipments/sandbox/deployment-patch.yaml

  echo -e "Configuration files adjusted. AWS Region: ${NEW_AWS_REGION}"
}
