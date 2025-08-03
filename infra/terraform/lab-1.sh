#!/bin/bash

TIMEFORMAT='=> Provisioning AWS resources for lab 1 done in %0lR'

time {
  echo -e "Starting provisioning resources with Terraform..."  

  echo -e "Adjusting monolithic app source code files..."  
  scripts/challenge1-replace-mon-files.sh
  
  echo -e "Preparing static source files..."  
  scripts/prepare-code-linux.sh
  #scripts/prepare-code-osx.sh
  
  echo -e "Bootstrap Terraform configuration..."  
  scripts/prepare-bootstrap-x86.sh
  #scripts/prepare-bootstrap-arm.sh
  
  echo -e "Provisioning AWS resources for legacy architecture with Terraform..."
  scripts/bootstrap-legacy-lab-prep-x86.sh
  #scripts/bootstrap-legacy-lab-prep-arm.sh

  echo -e "Provisioning AWS resources for cloud native architecture with Terraform..."
  scripts/bootstrap-cn.sh
}
