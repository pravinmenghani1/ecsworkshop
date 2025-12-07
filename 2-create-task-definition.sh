#!/bin/bash
set -e

REGION="us-west-2"

echo "Registering nginx task definition"
aws ecs register-task-definition \
    --family nginx-task \
    --network-mode awsvpc \
    --requires-compatibilities FARGATE \
    --cpu 256 \
    --memory 512 \
    --execution-role-arn arn:aws:iam::$(aws sts get-caller-identity --query Account --output text):role/ecsTaskExecutionRole \
    --container-definitions '[
        {
            "name": "nginx",
            "image": "nginx:latest",
            "portMappings": [
                {
                    "containerPort": 80,
                    "protocol": "tcp"
                }
            ],
            "essential": true
        }
    ]' \
    --region $REGION

echo "Task definition registered successfully!"
