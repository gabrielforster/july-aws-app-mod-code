#!/bin/bash

TIMEFORMAT='=> E-commerce deployment clean up done in %0lR'

time {
  echo -e "=> Removing deployment from EKS..."

  kubectx production

  kubectl delete all --all -n ecommerce-prod
  kubectl delete ns ecommerce-prod 

  echo -e "=> Kubernetes resources deleted properly"
}