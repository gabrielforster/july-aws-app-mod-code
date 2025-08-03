#!/bin/bash

TIMEFORMAT='=> Legacy Lab App architecture cleaned up in %0lR'

time {
  echo -e "Starting legacy architecture deletion"

  cd lablegacyapp

  terraform destroy -var-file legacyapp.tfvars -auto-approve

  rm -rf .terraform

  echo -e "Legacy architecture removed successfully"
}