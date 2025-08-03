#!/bin/bash

TIMEFORMAT='=> Deploy monolithic app done in %0lR'

time {
  echo -e "Starting Monolithic app build"

  echo -e "Deleting older application binary..."
  rm -f ../../infra/terraform/lablegacyapp/ecommerce.zip

  cd ../../monolithic/ecommerce

  mvn clean package -DskipTests=true

  cd target

  mv ecommerce-*.jar ecommerce.jar

  zip -r ecommerce.zip ecommerce.jar

  mv ecommerce.zip ../../../infra/terraform/lablegacyapp/ecommerce.zip

  echo -e "Legacy app build finished"

  echo -e "Starting legacy architecture provisioning"

  cd ../../../infra/terraform/lablegacyapp

  terraform init
  terraform apply -var-file legacyapp.tfvars -auto-approve

  echo -e "Legacy architecture provisioned successfully"

  EXTERNAL_IP=$(aws elbv2 describe-load-balancers --query 'LoadBalancers[?starts_with(LoadBalancerName, `appmod-ecommerce`) == `true`]' | jq -r '.[0].DNSName')
  echo -e "External ALB DNS is ${EXTERNAL_IP}"

  APP_HEALTH=""
  while [ "$APP_HEALTH" != "up" ]; do
    APP_HEALTH=$(curl -s http://$EXTERNAL_IP/ecommerce/health | jq -r '.status')
    [ "$APP_HEALTH" != "up" ] && sleep 5
  done

  echo "=> Monolithic ecommerce is up and ready to receive traffic"
}
