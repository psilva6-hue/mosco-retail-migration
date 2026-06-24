#!/bin/bash
# deploy_migrated.sh
REGION="us-west-2"
AMI_LINUX="ami-093519dd7c6d05c92"
AMI_WINDOWS="ami-0b6fe8e72390f9e70"
KEY_NAME="mosco-retail-key-west"
SG_ID="sg-04be6d2b01737419e"
SUBNET_A="subnet-0d6f5dec921bedf42"
SUBNET_B="subnet-042bab8e749f6db2f"

echo "Lanzando instancia Linux migrada..."
aws ec2 run-instances \
  --region "$REGION" \
  --image-id "$AMI_LINUX" \
  --instance-type t2.micro \
  --key-name "$KEY_NAME" \
  --security-group-ids "$SG_ID" \
  --subnet-id "$SUBNET_A" \
  --associate-public-ip-address \
  --tag-specifications "ResourceType=instance,Tags=[{Key=Name,Value=MoscoRetail-Linux-Migrada},{Key=Proyecto,Value=MoscoRetail}]" \
  --output json

echo "Lanzando instancia Windows migrada..."
aws ec2 run-instances \
  --region "$REGION" \
  --image-id "$AMI_WINDOWS" \
  --instance-type t2.micro \
  --key-name "$KEY_NAME" \
  --security-group-ids "$SG_ID" \
  --subnet-id "$SUBNET_B" \
  --associate-public-ip-address \
  --tag-specifications "ResourceType=instance,Tags=[{Key=Name,Value=MoscoRetail-Windows-Migrada},{Key=Proyecto,Value=MoscoRetail}]" \
  --output json
