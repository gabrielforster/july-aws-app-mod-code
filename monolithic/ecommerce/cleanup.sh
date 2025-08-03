#!/bin/bash

TIMEFORMAT='=> Legacy monolithic app cleaned up in %0lR'

time {
  echo -e "Starting monolithic app assets clean up"

  rm -rf target

  echo -e "Starting legacy architecture deletion"

  cd ../../infra/terraform/lablegacyapp

  terraform destroy -var-file legacyapp.tfvars -auto-approve

  rm -rf .terraform

  echo -e "Legacy architecture removed successfully"
}