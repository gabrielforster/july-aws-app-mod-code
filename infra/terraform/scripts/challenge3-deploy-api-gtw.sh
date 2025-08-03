#!/bin/bash

TIMEFORMAT='=> Deploy API GTW done in %0lR'

time {
  echo -e "=> Deleting existing API GTW REST API..."
  API_GTW_ID=$(aws apigateway get-rest-apis --query 'items[?starts_with(name, `appmod-journey-api`) == `true`]' | jq -r '.[0].id')
  echo -e "Existing API Gateway REST API has id ${API_GTW_ID}"
  aws apigateway delete-rest-api --rest-api-id $API_GTW_ID
  echo -e "=> Existing API GTW REST API deleted..."

  echo -e "=> Deploying API GTW..."

  ALB_DNS=$(aws elbv2 describe-load-balancers --query 'LoadBalancers[?starts_with(LoadBalancerName, `appmod-ecommerce`) == `true`]' | jq -r '.[0].DNSName')
  echo -e "External ALB DNS is ${ALB_DNS}"

  ALB_K8S_DNS=$(aws elbv2 describe-load-balancers --query 'LoadBalancers[?starts_with(LoadBalancerName, `k8s-ecommerceprodlb`) == `true`]' | jq -r '.[0].DNSName')
  echo -e "External ALB K8S DNS is ${ALB_K8S_DNS}"

  sed -e " \
  s|@ALB_DNS@|${ALB_DNS}|g; \
  s|@ALB_K8S_DNS@|${ALB_K8S_DNS}|g;" \
  templates/amj-prod-chall3-swagger-apigtw.json.template > ../terraform/amj-prod-chall3-swagger-apigtw.json

  aws apigateway import-rest-api --parameters endpointConfigurationTypes=REGIONAL --cli-binary-format raw-in-base64-out --body file://amj-prod-chall3-swagger-apigtw.json

  AWS_REGION=$(aws ec2 describe-availability-zones --output text --query 'AvailabilityZones[0].[RegionName]')
  STAGE_NAME="prod"
  NEW_API_GTW_ID=$(aws apigateway get-rest-apis --query 'items[?starts_with(name, `appmod-journey-api`) == `true`]' | jq -r '.[0].id')
  echo -e "New API Gateway REST API has id ${NEW_API_GTW_ID}"

  aws apigateway create-deployment --region $AWS_REGION --rest-api-id $NEW_API_GTW_ID --stage-name $STAGE_NAME

  INVOKE_URL="https://${NEW_API_GTW_ID}.execute-api.${AWS_REGION}.amazonaws.com/${STAGE_NAME}"
  echo -e "API Gateway invoke URL is ${INVOKE_URL}"
  
  rm -f ../terraform/amj-prod-chall3-swagger-apigtw.json

  sed -e " \
  s|@API_GTW_INVOKE_URL@|${INVOKE_URL}|g;" \
  templates/CustomersACLImpl.java.template > ../../monolithic/ecommerce/src/main/java/com/aws/ecommerce/monolithic/service/CustomersACLImpl.java
} 