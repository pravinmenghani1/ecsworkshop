#!/bin/bash
set -e

REGION="us-west-2"
VPC_ID=$(aws ec2 describe-vpcs --filters "Name=isDefault,Values=true" --query "Vpcs[0].VpcId" --output text --region $REGION)

echo "Creating security group in VPC: $VPC_ID"
SG_ID=$(aws ec2 create-security-group \
    --group-name nginx-sg \
    --description "Security group for nginx ECS tasks" \
    --vpc-id $VPC_ID \
    --region $REGION \
    --query 'GroupId' \
    --output text)

echo "Security group created: $SG_ID"

echo "Adding inbound rule for port 80"
aws ec2 authorize-security-group-ingress \
    --group-id $SG_ID \
    --protocol tcp \
    --port 80 \
    --cidr 0.0.0.0/0 \
    --region $REGION

echo "Security group configured successfully!"
echo "SG_ID=$SG_ID" > sg-id.txt
