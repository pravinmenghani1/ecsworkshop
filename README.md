# ECS Nginx Deployment Scripts

## Prerequisites
- AWS CLI installed and configured with credentials
- Appropriate AWS permissions for ECS, EC2, and IAM

## Execution Steps

Run the scripts in order:

```bash
# Step 0: Set up IAM role (required for ECS task execution)
chmod +x 0-setup-iam-role.sh
./0-setup-iam-role.sh

# Step 1: Create ECS cluster
chmod +x 1-create-cluster.sh
./1-create-cluster.sh

# Step 2: Register nginx task definition
chmod +x 2-create-task-definition.sh
./2-create-task-definition.sh

# Step 3: Create security group
chmod +x 3-create-security-group.sh
./3-create-security-group.sh

# Step 4: Run nginx task
chmod +x 4-run-nginx-task.sh
./4-run-nginx-task.sh
```

## Configuration
All scripts use `us-east-1` region by default. Edit the `REGION` variable in each script to change regions.

## Cleanup
To remove resources:
```bash
aws ecs delete-cluster --cluster nginx-cluster --region us-east-1
aws ec2 delete-security-group --group-id <SG_ID> --region us-east-1
```
