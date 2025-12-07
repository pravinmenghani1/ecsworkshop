#!/bin/bash
set -e

CLUSTER_NAME="nginx-cluster"
REGION="us-west-2"

# Get default VPC subnets
SUBNETS=$(aws ec2 describe-subnets \
    --filters "Name=default-for-az,Values=true" \
    --query "Subnets[*].SubnetId" \
    --output text \
    --region $REGION | tr '\t' ',')

# Get security group ID
SG_ID=$(cat sg-id.txt | cut -d'=' -f2)

echo "Running nginx task on cluster: $CLUSTER_NAME"
aws ecs run-task \
    --cluster $CLUSTER_NAME \
    --launch-type FARGATE \
    --task-definition nginx-task \
    --network-configuration "awsvpcConfiguration={subnets=[$SUBNETS],securityGroups=[$SG_ID],assignPublicIp=ENABLED}" \
    --region $REGION

echo "Nginx task started successfully!"
echo "Getting task public IP..."
sleep 10

TASK_ARN=$(aws ecs list-tasks --cluster $CLUSTER_NAME --region $REGION --query 'taskArns[0]' --output text)
ENI_ID=$(aws ecs describe-tasks --cluster $CLUSTER_NAME --tasks $TASK_ARN --region $REGION --query 'tasks[0].attachments[0].details[?name==`networkInterfaceId`].value' --output text)
PUBLIC_IP=$(aws ec2 describe-network-interfaces --network-interface-ids $ENI_ID --region $REGION --query 'NetworkInterfaces[0].Association.PublicIp' --output text)

echo "Nginx is accessible at: http://$PUBLIC_IP"
