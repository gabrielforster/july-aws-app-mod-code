#!/bin/bash

TIMEFORMAT='=> Bootstraping frontent deployment done in %0lR'

time {
  echo -e "Starting frontend assets build"

  echo -e "Checking if the backend architecture is already created..."

  ALB_DNS=$(aws elbv2 describe-load-balancers --query 'LoadBalancers[?starts_with(LoadBalancerName, `appmod-ecommerce`) == `true`]' | jq -r '.[0].DNSName')
  
  if [ -z "$ALB_DNS" ]; then
    echo -e "Backend architecture is not created!"
    echo -e "Please create the backend stack first (legacy or cloud native). Frontend will not be created."
    echo -e "Script will exit now."
    exit 1
  fi

  echo -e "Deleting older frontend binary..."
  rm -f frontend/ecommerce-frontend.zip

  echo -e "Building frontend assets..."
  cd ../../frontend/ecommerce-frontend

  rm -rf lib
  rm -rf node_modules
  sleep 2
  npm install
  npm run build

  zip -r ecommerce-frontend.zip lib -x '**/.DS_Store' -x '**/__MACOSX'
  mv ecommerce-frontend.zip ../../infra/terraform/frontend/ecommerce-frontend.zip

  echo -e "Front assets build finished"

  echo -e "Starting frontend architecture provisioning"

  cd ../../infra/terraform/frontend
  
  echo -e "Backend is hosted at ${ALB_DNS}"

  terraform init
  terraform apply -var-file="frontend.tfvars" -var backend_dns="${ALB_DNS}" -auto-approve

  echo -e "Frontend architecture provisioned successfully"
}
