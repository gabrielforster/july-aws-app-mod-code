#!/bin/bash

yum update -y
dnf update -y
dnf install mariadb105 -y
yum install java-17-amazon-corretto -y

mkdir app
cd app/

echo -e "S3 APP URI is ${s3_app_uri}"
aws s3 cp ${s3_app_uri} ecommerce.zip
unzip ecommerce.zip

java -Dspring.profiles.active=prod -jar ecommerce.jar --sm.creds.name=${sm_creds_name}
