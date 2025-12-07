#!/bin/bash
set -e

CLUSTER_NAME="nginx-cluster"
REGION="us-west-2"

echo "Creating ECS cluster: $CLUSTER_NAME"
aws ecs create-cluster \
    --cluster-name $CLUSTER_NAME \
    --region $REGION

echo "Cluster created successfully!"
