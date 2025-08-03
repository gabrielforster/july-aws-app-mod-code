#!/bin/bash

TIMEFORMAT='=> Legacy architecture cleaned up in %0lR'

time {
  echo -e "Starting legacy architecture deletion"

  cd legacy

  terraform destroy -var-file legacy.tfvars -auto-approve

  rm -rf .terraform

  echo -e "Legacy architecture removed successfully"
}