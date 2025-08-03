#!/bin/bash
# Get AWS Account ID
ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text)
echo "AWS Account ID: $ACCOUNT_ID"

ROLE_NAME="Amazon_EventBridge_Invoke_Sqs_ordersplaced"
TRUST_POLICY='{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::'"${ACCOUNT_ID}"':root"
      },
      "Action": "sts:AssumeRole"
    }
  ]
}'

TRUST_POLICY='{
    "Version": "2012-10-17",
    "Statement": [
        {
            "Sid": "TrustEventBridgeService",
            "Effect": "Allow",
            "Principal": {
                "Service": "events.amazonaws.com"
            },
            "Action": "sts:AssumeRole",
            "Condition": {
                "StringEquals": {
                    "aws:SourceAccount": '"${ACCOUNT_ID}"',
                    "aws:SourceArn": "arn:aws:events:us-east-1:'"${ACCOUNT_ID}"':rule/appmod-ecommerce-cloudnative-bus/orders-placed-rule"
                }
            }
        }
    ]
}'

PERMISSION_POLICY='{
    "Version": "2012-10-17",
    "Statement": [
        {
            "Effect": "Allow",
            "Action": [
                "sqs:SendMessage"
            ],
            "Resource": [
                "arn:aws:sqs:us-east-1:'"${ACCOUNT_ID}"':appmod-ecommerce-cloudnative-placed-orders-queue"
            ]
        }
    ]
}'

# Create IAM role with trust relationship
aws iam create-role \
  --role-name $ROLE_NAME \
  --assume-role-policy-document "$TRUST_POLICY" \
  --description "Role for sending messages to SQS queue" \
  --max-session-duration 3600

# Attach permission policy to the role
aws iam put-role-policy \
  --role-name $ROLE_NAME \
  --policy-name "SQSSendMessagePolicy" \
  --policy-document "$PERMISSION_POLICY"

echo "Role $ROLE_NAME for Placed Orders created with SQS SendMessage permissions"

ROLE_NAME="Amazon_EventBridge_Invoke_Sqs_paymentsprocessed"
TRUST_POLICY='{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::'"${ACCOUNT_ID}"':root"
      },
      "Action": "sts:AssumeRole"
    }
  ]
}'

TRUST_POLICY='{
    "Version": "2012-10-17",
    "Statement": [
        {
            "Sid": "TrustEventBridgeService",
            "Effect": "Allow",
            "Principal": {
                "Service": "events.amazonaws.com"
            },
            "Action": "sts:AssumeRole",
            "Condition": {
                "StringEquals": {
                    "aws:SourceAccount": '"${ACCOUNT_ID}"',
                    "aws:SourceArn": "arn:aws:events:us-east-1:'"${ACCOUNT_ID}"':rule/appmod-ecommerce-cloudnative-bus/payments-processed-rule"
                }
            }
        }
    ]
}'

PERMISSION_POLICY='{
    "Version": "2012-10-17",
    "Statement": [
        {
            "Effect": "Allow",
            "Action": [
                "sqs:SendMessage"
            ],
            "Resource": [
                "arn:aws:sqs:us-east-1:'"${ACCOUNT_ID}"':appmod-ecommerce-cloudnative-payments-processed-queue"
            ]
        }
    ]
}'

# Create IAM role with trust relationship
aws iam create-role \
  --role-name $ROLE_NAME \
  --assume-role-policy-document "$TRUST_POLICY" \
  --description "Role for sending messages to SQS queue" \
  --max-session-duration 3600

# Attach permission policy to the role
aws iam put-role-policy \
  --role-name $ROLE_NAME \
  --policy-name "SQSSendMessagePolicy" \
  --policy-document "$PERMISSION_POLICY"

echo "Role $ROLE_NAME for PaymentProcessed created with SQS SendMessage permissions"