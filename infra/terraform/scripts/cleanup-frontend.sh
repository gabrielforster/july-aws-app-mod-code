#!/bin/bash

TIMEFORMAT='=> Frontend architecture cleaned up in %0lR'

time {
  echo -e "Starting frontend architecture deletion"

  cd frontend

  terraform destroy -var-file frontend.tfvars -auto-approve

  rm -rf .terraform

  echo -e "Frontend architecture removed successfully"
}