#!/bin/bash
set -e

REGISTRY_NAME="appmod-ecommerce-cloudnative-registry"

# Check registry existence
REGISTRY_EXISTS=$(aws schemas list-registries --query "Registries[?RegistryName=='${REGISTRY_NAME}'].RegistryName" --output text)
echo $REGISTRY_EXISTS

if [ "$REGISTRY_EXISTS" = "$REGISTRY_NAME" ]; then
    echo "Registry exists"

    # Delete all schemas in the registry
    echo "Deleting schemas in registry: $REGISTRY_NAME"
    NEXT_TOKEN=""
    while true; do
        RESPONSE=$(aws schemas list-schemas \
            --registry-name "$REGISTRY_NAME" \
            ${NEXT_TOKEN:+--next-token $NEXT_TOKEN} \
            --output json)
        
        SCHEMA_NAMES=$(echo "$RESPONSE" | jq -r '.Schemas[].SchemaName')
        
        for SCHEMA in $SCHEMA_NAMES; do
            echo "  Deleting schema: $SCHEMA"
            aws schemas delete-schema \
                --registry-name "$REGISTRY_NAME" \
                --schema-name "$SCHEMA"
        done

        NEXT_TOKEN=$(echo "$RESPONSE" | jq -r '.NextToken // empty')
        [ -z "$NEXT_TOKEN" ] && break
    done

    # Delete the registry itself
    echo "Deleting registry: $REGISTRY_NAME"
    aws schemas delete-registry --registry-name "$REGISTRY_NAME"

    echo "Successfully deleted registry '$REGISTRY_NAME' and all its schemas"

    # Create registry
    echo "Creating schema registry: ${REGISTRY_NAME}"
    aws schemas create-registry \
        --registry-name "${REGISTRY_NAME}" \
        --description "Registry for e-commerce application schemas"

    echo "Successfully created registry '$REGISTRY_NAME'"

    # Create schema PlacedOrder with validation
    SCHEMA_NAME="PlacedOrder"
    SCHEMA_TYPE="OpenApi3"
    SCHEMA_FILE="${HOME}/environment/appmod-ecommerce-found-swdecomp/infra/utils/orders/placed-order-schema.json"

    # Validate schema file exists
    if [ ! -f "${SCHEMA_FILE}" ]; then
        echo "Error: Schema file not found at ${SCHEMA_FILE}" >&2
        exit 1
    fi

    echo "Creating schema ${SCHEMA_NAME} in registry ${REGISTRY_NAME}"
    aws schemas create-schema \
        --registry-name "${REGISTRY_NAME}" \
        --schema-name "${SCHEMA_NAME}" \
        --type "${SCHEMA_TYPE}" \
        --content "file://${SCHEMA_FILE}" \
        --description "Schema for placed orders in e-commerce system"

    # Create schema PaymentProcessed with validation
    SCHEMA_NAME="PaymentProcessed"
    SCHEMA_TYPE="OpenApi3"
    SCHEMA_FILE="${HOME}/environment/appmod-ecommerce-found-swdecomp/infra/utils/payments/payment-processed-schema.json"

    # Validate schema file exists
    if [ ! -f "${SCHEMA_FILE}" ]; then
        echo "Error: Schema file not found at ${SCHEMA_FILE}" >&2
        exit 1
    fi

    echo "Creating schema ${SCHEMA_NAME} in registry ${REGISTRY_NAME}"
    aws schemas create-schema \
        --registry-name "${REGISTRY_NAME}" \
        --schema-name "${SCHEMA_NAME}" \
        --type "${SCHEMA_TYPE}" \
        --content "file://${SCHEMA_FILE}" \
        --description "Schema for placed orders in e-commerce system"

elif [ "$REGISTRY_EXISTS" = "None" ] || [ -z "$REGISTRY_EXISTS" ]; then
    echo "Registry not exists"

    # Create registry
    echo "Creating schema registry: ${REGISTRY_NAME}"
    aws schemas create-registry \
        --registry-name "${REGISTRY_NAME}" \
        --description "Registry for e-commerce application schemas"

    echo "Successfully created registry '$REGISTRY_NAME'"

    # Create schema PlacedOrder with validation
    SCHEMA_NAME="PlacedOrder"
    SCHEMA_TYPE="OpenApi3"
    SCHEMA_FILE="${HOME}/environment/appmod-ecommerce-found-swdecomp/infra/utils/orders/placed-order-schema.json"

    # Validate schema file exists
    if [ ! -f "${SCHEMA_FILE}" ]; then
        echo "Error: Schema file not found at ${SCHEMA_FILE}" >&2
        exit 1
    fi

    echo "Creating schema ${SCHEMA_NAME} in registry ${REGISTRY_NAME}"
    aws schemas create-schema \
        --registry-name "${REGISTRY_NAME}" \
        --schema-name "${SCHEMA_NAME}" \
        --type "${SCHEMA_TYPE}" \
        --content "file://${SCHEMA_FILE}" \
        --description "Schema for placed orders in e-commerce system"

    # Create schema PaymentProcessed with validation
    SCHEMA_NAME="PaymentProcessed"
    SCHEMA_TYPE="OpenApi3"
    SCHEMA_FILE="${HOME}/environment/appmod-ecommerce-found-swdecomp/infra/utils/payments/payment-processed-schema.json"

    # Validate schema file exists
    if [ ! -f "${SCHEMA_FILE}" ]; then
        echo "Error: Schema file not found at ${SCHEMA_FILE}" >&2
        exit 1
    fi

    echo "Creating schema ${SCHEMA_NAME} in registry ${REGISTRY_NAME}"
    aws schemas create-schema \
        --registry-name "${REGISTRY_NAME}" \
        --schema-name "${SCHEMA_NAME}" \
        --type "${SCHEMA_TYPE}" \
        --content "file://${SCHEMA_FILE}" \
        --description "Schema for placed orders in e-commerce system"

fi