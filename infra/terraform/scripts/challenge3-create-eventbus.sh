#!/bin/bash

# Initialize pagination variables
EVENT_BUS_NEXT_TOKEN=""

# Process all event buses
while true; do
    # List event buses with pagination
    echo "List event buses with pagination..."
    EVENT_BUS_RESPONSE=$(aws events list-event-buses \
        ${EVENT_BUS_NEXT_TOKEN:+--starting-token $EVENT_BUS_NEXT_TOKEN} \
        --output json)

    # Extract non-default event bus names using jq
    echo "Extract non-default event bus names..."
    BUS_NAMES=$(echo "$EVENT_BUS_RESPONSE" | \
        jq -r '.EventBuses[] | select(.Name != "default") | .Name')
    echo "${BUS_NAMES}"

    # Process each custom/partner event bus
    for BUS_NAME in $BUS_NAMES; do
        echo "Processing event bus: $BUS_NAME"
        
        # Delete all rules and their targets
        RULE_NEXT_TOKEN=""
        while true; do
            RULE_RESPONSE=$(aws events list-rules \
                --event-bus-name "$BUS_NAME" \
                --max-items 100 \
                ${RULE_NEXT_TOKEN:+--starting-token $RULE_NEXT_TOKEN} \
                --output json)
            
            # Extract rule names
            RULES=$(echo "$RULE_RESPONSE" | jq -r '.Rules[].Name')
            
            for RULE in $RULES; do
                echo "  Deleting rule: $RULE"
                
                # Remove all targets from the rule
                TARGET_IDS=$(aws events list-targets-by-rule \
                    --rule "$RULE" \
                    --event-bus-name "$BUS_NAME" \
                    --query "Targets[].Id" \
                    --output text)
                
                if [ -n "$TARGET_IDS" ]; then
                    echo "    Removing targets: $TARGET_IDS"
                    aws events remove-targets \
                        --rule "$RULE" \
                        --event-bus-name "$BUS_NAME" \
                        --ids $TARGET_IDS
                fi
                
                # Delete the rule
                aws events delete-rule \
                    --name "$RULE" \
                    --event-bus-name "$BUS_NAME"
            done
            
            # Pagination check
            RULE_NEXT_TOKEN=$(echo "$RULE_RESPONSE" | jq -r '.NextToken // empty')
            [ -z "$RULE_NEXT_TOKEN" ] && break
        done
        
        # Delete the event bus
        echo "  Deleting event bus: $BUS_NAME"
        aws events delete-event-bus --name "$BUS_NAME"
    done
    
    # Pagination check
    EVENT_BUS_NEXT_TOKEN=$(echo "$EVENT_BUS_RESPONSE" | jq -r '.NextToken // empty')
    [ -z "$EVENT_BUS_NEXT_TOKEN" ] && break
done

echo "All non-default event buses deletion completed"


# Create the event bus
EVENT_BUS_NAME="appmod-ecommerce-cloudnative-bus"
aws events create-event-bus --name "$EVENT_BUS_NAME"

echo "Event bus '$EVENT_BUS_NAME' created successfully."


# Create the first EventBridge rule with custom pattern
RULE_NAME="orders-placed-rule"
AWS_REGION="us-east-1"  # Update with your region
SQS_QUEUE_NAME="appmod-ecommerce-cloudnative-placed-orders-queue"

aws events put-rule \
  --name $RULE_NAME \
  --event-pattern '{"detail-type": ["Order Placed"]}' \
  --event-bus-name $EVENT_BUS_NAME \
  --region $AWS_REGION

# Get SQS Queue ARN
SQS_QUEUE_ARN=$(aws sqs get-queue-attributes \
  --queue-url "https://sqs.${AWS_REGION}.amazonaws.com/$(aws sts get-caller-identity --query Account --output text)/${SQS_QUEUE_NAME}" \
  --attribute-names QueueArn \
  --query Attributes.QueueArn \
  --output text \
  --region $AWS_REGION)

# Add SQS queue as target
ROLE_ARN="arn:aws:iam::${ACCOUNT_ID}:role/Amazon_EventBridge_Invoke_Sqs_ordersplaced"
aws events put-targets \
  --rule $RULE_NAME \
  --event-bus-name $EVENT_BUS_NAME \
  --targets "Id"="sqs-target-1","Arn"="$SQS_QUEUE_ARN","RoleArn"="$ROLE_ARN" \
  --region $AWS_REGION

echo "EventBridge rule ${RULE_NAME} created and configured to target SQS queue ${SQS_QUEUE_NAME}"

# Create the second EventBridge rule with custom pattern
RULE_NAME="payments-processed-rule"
AWS_REGION="us-east-1"  # Update with your region
SQS_QUEUE_NAME="appmod-ecommerce-cloudnative-payments-processed-queue"

aws events put-rule \
  --name $RULE_NAME \
  --event-pattern '{"detail-type": ["Payment Processed"]}' \
  --event-bus-name $EVENT_BUS_NAME \
  --region $AWS_REGION

# Get SQS Queue ARN
SQS_QUEUE_ARN=$(aws sqs get-queue-attributes \
  --queue-url "https://sqs.${AWS_REGION}.amazonaws.com/$(aws sts get-caller-identity --query Account --output text)/${SQS_QUEUE_NAME}" \
  --attribute-names QueueArn \
  --query Attributes.QueueArn \
  --output text \
  --region $AWS_REGION)

# Add SQS queue as target
ROLE_ARN="arn:aws:iam::${ACCOUNT_ID}:role/Amazon_EventBridge_Invoke_Sqs_paymentsprocessed"
aws events put-targets \
  --rule $RULE_NAME \
  --event-bus-name $EVENT_BUS_NAME \
  --targets "Id"="sqs-target-1","Arn"="$SQS_QUEUE_ARN","RoleArn"="$ROLE_ARN" \
  --region $AWS_REGION

echo "EventBridge rule ${RULE_NAME} created and configured to target SQS queue ${SQS_QUEUE_NAME}"
