#!/bin/bash

TIMEFORMAT='=> Legacy Lab Prep architecture cleaned up in %0lR'

time {
  echo -e "Starting legacy architecture deletion"

  cd lablegacyprep

  terraform destroy -var-file legacy.tfvars -auto-approve

  rm -rf .terraform

  rm -f ../lablegacyapp/legacyapp.tfvars

  echo -e "Legacy architecture removed successfully"
}