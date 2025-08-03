#!/bin/bash

TIMEFORMAT='=> Provisioning AWS resources for lab 3 done in %0lR'

time {
  echo -e "Starting provisioning resources with Terraform..."  
  chmod +x scripts/*.*
  
  echo -e "Adjusting monolithic app source code files..."  
  scripts/challenge3-replace-mon-files.sh

  echo -e "Deploying customers, payments and shipments microservices..."
  scripts/challenge3-clean-deploy-micro.sh

  echo -e "Deploying API Gateway REST API..."
  scripts/challenge3-deploy-api-gtw.sh

  echo -e "Redeploying monolithic application..."
  scripts/challenge3-deploy-monolith.sh

  echo -e "Deploying IAM Roles..."
  scripts/challenge3-create-iam-role.sh

  echo -e "Deploying SQS Queues..."
  scripts/challenge3-create-sqs-queues.sh

  echo -e "Deploying Schema Registry and Schema..."
  scripts/challenge3-create-schema-registry.sh

  echo -e "Deploying Event Bus and Rules..."
  scripts/challenge3-create-eventbus.sh

  echo -e "Restarting Shipment Microservices"
  kubectl delete pods -l app=shipments -n ecommerce-prod
}
