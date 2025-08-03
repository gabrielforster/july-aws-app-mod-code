#!/bin/bash

TIMEFORMAT='=> Bootstraping legacy deployment done in %0lR'

time {
  echo -e "Starting Legacy app build"

  echo -e "Deleting older application binary..."
  rm -f legacy/ecommerce.zip

  cd ../../monolithic/ecommerce
  mvn clean package -DskipTests=true

  cd target

  mv ecommerce-*.jar ecommerce.jar

  zip -r ecommerce.zip ecommerce.jar

  mv ecommerce.zip ../../../infra/terraform/legacy/ecommerce.zip

  echo -e "Legacy app build finished"

  echo -e "Starting legacy architecture provisioning"

  cd ../../../infra/terraform/legacy

  terraform init
  terraform apply -var-file legacy.tfvars -auto-approve

  echo -e "Legacy architecture provisioned successfully"

  EXTERNAL_IP=$(terraform output -raw alb_dns)
  echo -e "External ALB DNS is ${EXTERNAL_IP}"

  APP_HEALTH=""
  while [ "$APP_HEALTH" != "up" ]; do
    APP_HEALTH=$(curl -s http://$EXTERNAL_IP/ecommerce/health | jq -r '.status')
    [ "$APP_HEALTH" != "up" ] && sleep 5
  done

  echo "=> Monolithic ecommerce is up and ready to receive traffic"
}
