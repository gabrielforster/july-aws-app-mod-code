#!/bin/bash

TIMEFORMAT='=> Bootstraping workshop environment done in %0lR'

time {
  echo -e "Starting workshop provisioning"
  
  echo -e "Disabling temporary AWS credentials..."
  aws cloud9 update-environment  --environment-id $C9_PID --managed-credentials-action DISABLE
  rm -vf ${HOME}/.aws/credentials
  
  echo -e "Setting up AWS REGION..."
  export ACCOUNT_ID=$(aws sts get-caller-identity --output text --query Account)
  TOKEN=`curl -X PUT "http://169.254.169.254/latest/api/token" -H "X-aws-ec2-metadata-token-ttl-seconds: 21600"` && export AWS_REGION=$(curl -H "X-aws-ec2-metadata-token: $TOKEN" http://169.254.169.254/latest/dynamic/instance-identity/document|grep region|awk -F\" '{print $4}'``)
  test -n "$AWS_REGION" && echo AWS_REGION is "$AWS_REGION" || echo AWS_REGION is not set  
  echo "export ACCOUNT_ID=${ACCOUNT_ID}" | tee -a ~/.bash_profile
  echo "export AWS_REGION=${AWS_REGION}" | tee -a ~/.bash_profile
  aws configure set default.region ${AWS_REGION}
  aws configure get default.region

  mkdir tmp
  cd tmp
  
  echo -e "Installing Terraform...."
  sudo yum install -y yum-utils
  sudo yum-config-manager --add-repo https://rpm.releases.hashicorp.com/AmazonLinux/hashicorp.repo
  sudo yum -y install terraform
  terraform --version 
  
  echo -e "Installing Kubernentes tools...."
  curl -O https://s3.us-west-2.amazonaws.com/amazon-eks/1.30.2/2024-07-12/bin/linux/amd64/kubectl
  chmod +x ./kubectl
  mkdir -p $HOME/bin && cp ./kubectl $HOME/bin/kubectl && export PATH=$HOME/bin:$PATH
  echo 'export PATH=$HOME/bin:$PATH' >> ~/.bashrc
  kubectl version --client
  
  sudo git clone https://github.com/ahmetb/kubectx /opt/kubectx
  sudo ln -s /opt/kubectx/kubectx /usr/local/bin/kubectx

  echo -e "Installing Skaffold...."    
  curl -Lo skaffold https://storage.googleapis.com/skaffold/releases/latest/skaffold-linux-amd64 && \
  sudo install skaffold /usr/local/bin/       

  echo -e "Installing Maven...."    
  sudo wget http://repos.fedorapeople.org/repos/dchen/apache-maven/epel-apache-maven.repo -O /etc/yum.repos.d/epel-apache-maven.repo
  sudo sed -i s/\$releasever/6/g /etc/yum.repos.d/epel-apache-maven.repo
  sudo yum install -y apache-maven
  mvn --version     
  
  echo -e "Setting up Python alias...."    
  echo 'alias python=/usr/bin/python3' >> ~/.bashrc
  source ~/.bashrc

  cd ../
  rm -rf tmp
  
  echo -e "Workshop provisioned successfully"
}
