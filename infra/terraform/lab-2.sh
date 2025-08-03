#!/bin/bash

TIMEFORMAT='=> Provisioning AWS resources for lab 2 done in %0lR'

time {
  echo -e "Starting provisioning resources with Terraform..."  
  
  echo -e "Adjusting monolithic app source code files..."  
  scripts/challenge2-replace-mon-files.sh

  echo -e "Deploying customers microservices..."
  scripts/challenge2-clean-deploy-cust.sh

  echo -e "Deploying API Gateway REST API..."
  scripts/challenge2-deploy-api-gtw.sh

  echo -e "Redeploying monolithic application..."
  scripts/challenge2-deploy-monolith.sh
}
