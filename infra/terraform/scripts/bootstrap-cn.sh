#!/bin/bash

TIMEFORMAT='=> Bootstraping cloud native deployment done in %0lR'

time {
  echo -e "Starting cloud native architecture provisioning"

  cd cloudnative

  terraform init
  terraform apply -var-file cloudnative.tfvars -auto-approve

  echo -e "Adding Kube context for EKS clusters"

  AWS_REGION=$(aws ec2 describe-availability-zones --output text --query 'AvailabilityZones[0].[RegionName]')
  EKS_CLUSTER_NAME=$(terraform output -raw eks_cluster_name)

  echo -e "EKS_CLUSTER is ${EKS_CLUSTER_NAME}"
  echo -e "REGION is ${AWS_REGION}"

  # This could be a different cluster. Here, the idea is to use the same cluster to reduce costs.
  # Therefore, it is created 2 kube profiles pointing to the same cluster.
  aws eks update-kubeconfig --name $EKS_CLUSTER_NAME --region $AWS_REGION
  kubectx production=$(kubectx -c)
  
  aws eks update-kubeconfig --name $EKS_CLUSTER_NAME --region $AWS_REGION
  kubectx sandbox=$(kubectx -c)

  echo -e "Cloud native architecture provisioned successfully"
}
