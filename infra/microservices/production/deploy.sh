#!/bin/bash

TIMEFORMAT='=> E-commerce build and deployment to production done in %0lR'

time {
  echo -e "=> Defining env vars..."

  AWS_REGION=$(aws ec2 describe-availability-zones --output text --query 'AvailabilityZones[0].[RegionName]')
  AWS_ACCOUNT_ID=$(aws sts get-caller-identity --output text --query 'Account')
  ECR_REGISTRY="${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com"

  CUSTOMERS_SVC="customers"
  CUSTOMERS_VERSION="latest"
  CUSTOMERS_IMAGE_TAG="${ECR_REGISTRY}/${CUSTOMERS_SVC}:${CUSTOMERS_VERSION}"

  ORDERS_SVC="orders"
  ORDERS_VERSION="latest"
  ORDERS_IMAGE_TAG="${ECR_REGISTRY}/${ORDERS_SVC}:${ORDERS_VERSION}"

  SHIPMENTS_SVC="shipments"
  SHIPMENTS_VERSION="latest"
  SHIPMENTS_IMAGE_TAG="${ECR_REGISTRY}/${SHIPMENTS_SVC}:${SHIPMENTS_VERSION}"

  PAYMENTS_SVC="payments"
  PAYMENTS_VERSION="latest"
  PAYMENTS_IMAGE_TAG="${ECR_REGISTRY}/${PAYMENTS_SVC}:${PAYMENTS_VERSION}"

  echo -e "AWS REGION is ${AWS_REGION}"
  echo -e "ECR REGISTRY is ${ECR_REGISTRY}"

  echo -e "=> Authenticate with Amazon ECR..."

  aws ecr get-login-password --region $AWS_REGION | docker login --username AWS --password-stdin $ECR_REGISTRY

  echo -e "=> Building container images..."

  cd ../../../microservices/orders
  
  docker build -t orders .
  docker tag orders:latest $ORDERS_IMAGE_TAG
  docker push $ORDERS_IMAGE_TAG

  cd ../customers
  
  docker build -t customers .
  docker tag customers:latest $CUSTOMERS_IMAGE_TAG
  docker push $CUSTOMERS_IMAGE_TAG

  cd ../payments
  
  docker build -t payments .
  docker tag payments:latest $PAYMENTS_IMAGE_TAG
  docker push $PAYMENTS_IMAGE_TAG

  cd ../shipments
  
  docker build -t shipments .
  docker tag shipments:latest $SHIPMENTS_IMAGE_TAG
  docker push $SHIPMENTS_IMAGE_TAG

  echo -e "=> Deploying microservices to EKS..."

  kubectx production

  cd ../../infra/microservices/kustomize
  
  kubectl apply -k overlays/orders/prod
  kubectl apply -k overlays/customers/prod
  kubectl apply -k overlays/payments/prod
  kubectl apply -k overlays/shipments/prod

  echo -e "=> Microservices deployed successfully"

  echo -e "=> Waiting for the external ingress endpoint to be available..."

  EXTERNAL_IP=""
  while [ -z $EXTERNAL_IP ]; do
    EXTERNAL_IP=$(kubectl get ingress http-shipments-ingress-external -o=jsonpath="{.status.loadBalancer.ingress[0].hostname}" -n ecommerce-prod)
    [ -z "$EXTERNAL_IP" ] && sleep 3
  done
  echo "=> Ingress endpoint: ${EXTERNAL_IP}"

  echo -e "=> Waiting for the microservices to become healthy through the Ingress..."

  APP_HEALTH=""
  while [ "$APP_HEALTH" != "up" ]; do
    APP_HEALTH=$(curl -s http://$EXTERNAL_IP/shipments/health | jq -r '.status')
    [ "$APP_HEALTH" != "up" ] && sleep 5
  done

  echo "=> Microservices are up and ready to receive traffic"
}