#!/bin/bash

TIMEFORMAT='=> Cloud native architecture cleaned up in %0lR'

time {
  echo -e "Starting cloud native architecture deletion"

  cd cloudnative

  terraform destroy -var-file cloudnative.tfvars -auto-approve

  rm -rf .terraform

  echo -e "Cloud native architecture removed successfully"

  echo -e "Waiting to start kube context deletion.."
  sleep 2

  kubectl config delete-context sandbox

  kubectl config delete-context production

  echo -e "Kube context removed successfully"
}