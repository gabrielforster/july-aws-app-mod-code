#!/bin/bash

TIMEFORMAT='=> Payments microservice build and deployment to production done in %0lR'

time {
  echo -e "=> Defining env vars..."

  AWS_REGION=$(aws ec2 describe-availability-zones --output text --query 'AvailabilityZones[0].[RegionName]')
  AWS_ACCOUNT_ID=$(aws sts get-caller-identity --output text --query 'Account')
  ECR_REGISTRY="${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com"

  PAYMENTS_SVC="payments"
  PAYMENTS_VERSION="latest"
  PAYMENTS_IMAGE_TAG="${ECR_REGISTRY}/${PAYMENTS_SVC}:${PAYMENTS_VERSION}"

  echo -e "AWS REGION is ${AWS_REGION}"
  echo -e "ECR REGISTRY is ${ECR_REGISTRY}"

  echo -e "=> Authenticate with Amazon ECR..."

  aws ecr get-login-password --region $AWS_REGION | docker login --username AWS --password-stdin $ECR_REGISTRY

  echo -e "=> Building container images..."

  cd ../../../microservices/payments
  
  docker build -t payments .
  docker tag payments:latest $PAYMENTS_IMAGE_TAG
  docker push $PAYMENTS_IMAGE_TAG

  echo -e "=> Deploying microservices to EKS..."

  kubectx production

  cd ../../infra/microservices/kustomize
  
  kubectl apply -k overlays/payments/prod

  echo -e "=> Payments microservice deployed successfully"

  echo -e "=> Waiting for the external ingress endpoint to be available..."

  EXTERNAL_IP=""
  while [ -z $EXTERNAL_IP ]; do
    EXTERNAL_IP=$(kubectl get ingress http-payments-ingress-external -o=jsonpath="{.status.loadBalancer.ingress[0].hostname}" -n ecommerce-prod)
    [ -z "$EXTERNAL_IP" ] && sleep 3
  done
  echo "=> Ingress endpoint: ${EXTERNAL_IP}"

  echo -e "=> Waiting for the payments microservice to become healthy through the Ingress..."

  APP_HEALTH=""
  while [ "$APP_HEALTH" != "up" ]; do
    APP_HEALTH=$(curl -s http://$EXTERNAL_IP/payments/health | jq -r '.status')
    [ "$APP_HEALTH" != "up" ] && sleep 5
  done

  echo "=> Payments microservice is up and ready to receive traffic"
}