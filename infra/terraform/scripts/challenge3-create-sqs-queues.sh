#!/bin/bash

# Initialize variables for pagination
NEXT_TOKEN=""
WAIT_MINUTES=0
# Loop through all pages of SQS queues and delete
while true; do
  # List queues with pagination parameters
  RESPONSE=$(aws sqs list-queues --max-items 1000 --page-size 1000 ${NEXT_TOKEN:+--starting-token $NEXT_TOKEN} --output json)
  
  # Extract queue URLs using jq
  QUEUE_URLS=$(echo "$RESPONSE" | jq -r '.QueueUrls[]')
  
  # Delete each queue
  for URL in $QUEUE_URLS; do
    echo "Deleting queue: $URL"
    aws sqs delete-queue --queue-url "$URL"
    WAIT_MINUTES=1
  done

  # Check for next token
  NEXT_TOKEN=$(echo "$RESPONSE" | jq -r '.NextToken // empty')
  if [ -z "$NEXT_TOKEN" ]; then
    break
  fi
done

echo "All SQS queues deletion commands executed"

if WAIT_MINUTES==1; then
  echo "Waiting 2 minutes before creating SQS Queue..."
  sleep 120
  
  # Create the first queue
  aws sqs create-queue --queue-name appmod-ecommerce-cloudnative-payments-processed-queue

  # Create the second queue
  aws sqs create-queue --queue-name appmod-ecommerce-cloudnative-placed-orders-queue

elif WAIT_MINUTES==0; then
  # Create the first queue
  aws sqs create-queue --queue-name appmod-ecommerce-cloudnative-payments-processed-queue

  # Create the second queue
  aws sqs create-queue --queue-name appmod-ecommerce-cloudnative-placed-orders-queue
fi