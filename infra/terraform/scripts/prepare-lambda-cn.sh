#!/bin/bash

TIMEFORMAT='=> Provisioning Cloud Native DB provisioner Lambda done in %0lR'

time {
  echo -e "Creating the Lambda function for Cloud Native DB architecture..."

  echo -e "Deleting older Lambda provisioner..."
  rm -f cloudnative/db-provisioner-lambda.zip

  PYTHON_VERSION="python3.9"
  VENV_NAME="db-provisioner-lambda"

  cd ../utils/lambda-cn

  echo -e "Creating virtual environment..."
  virtualenv -p $PYTHON_VERSION env_$VENV_NAME

  source env_$VENV_NAME/bin/activate

  echo -e "Installing dependencies..."
  pip install -r requirements.txt

  deactivate

  echo -e "Copying the proper dependencies..."
  cp -r env_$VENV_NAME/lib/$PYTHON_VERSION/site-packages/PyMySQL-1.1.0.dist-info .
  cp -r env_$VENV_NAME/lib/$PYTHON_VERSION/site-packages/pymysql .  

  echo -e "Removing the virtual environment..."
  sleep 5
  rm -rf env_$VENV_NAME

  echo -e "Compressing the files..."
  zip -r db-provisioner-lambda.zip .

  echo -e "Cleaning up folders ..."
  rm -rf PyMySQL-1.1.0.dist-info
  rm -rf pymysql

  echo -e "Moving compressed Lambda function to proper folder..."
  mv db-provisioner-lambda.zip ../../terraform/cloudnative

  echo -e "Finished lambda preparation script execution"
}
