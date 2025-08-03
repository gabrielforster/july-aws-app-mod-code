#!/bin/bash

TIMEFORMAT='=> Preparing SPA setup Lambda done in %0lR'

time {
  echo -e "Creating the Lambda function for setting up the SPA..."

  echo -e "Deleting older Lambda function..."
  rm -f frontend/setup-spa-app-lambda.zip

  PYTHON_VERSION="python3.9"

  cd ../utils/lambda-frontend  

  echo -e "Compressing the files..."
  zip -r setup-spa-app-lambda.zip .

  echo -e "Moving compressed Lambda function to proper folder..."
  mv setup-spa-app-lambda.zip ../../terraform/frontend

  echo -e "Finished lambda preparation script execution"
}
