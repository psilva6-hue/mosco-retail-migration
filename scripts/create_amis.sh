#!/bin/bash
# create_amis.sh
REGION="us-east-1"
INSTANCE_LINUX="i-02e8d48666250ab82"
INSTANCE_WINDOWS="i-0aeddcd98f102d8c8"

echo "Creando AMI de la instancia Linux..."
AMI_LINUX_ID=$(aws ec2 create-image \
  --region "$REGION" \
  --instance-id "$INSTANCE_LINUX" \
  --name "MoscoRetail-Linux-AMI-$(date +%Y%m%d%H%M)" \
  --description "Respaldo automatizado VM Linux MoscoRetail" \
  --no-reboot \
  --query 'ImageId' \
  --output text)

echo "AMI Linux creada: $AMI_LINUX_ID"

echo "Creando AMI de la instancia Windows..."
AMI_WINDOWS_ID=$(aws ec2 create-image \
  --region "$REGION" \
  --instance-id "$INSTANCE_WINDOWS" \
  --name "MoscoRetail-Windows-AMI-$(date +%Y%m%d%H%M)" \
  --description "Respaldo automatizado VM Windows MoscoRetail" \
  --no-reboot \
  --query 'ImageId' \
  --output text)

echo "AMI Windows creada: $AMI_WINDOWS_ID"
echo "Guarda estos IDs, los necesitas para la migracion:"
echo "AMI_LINUX_ID=$AMI_LINUX_ID"
echo "AMI_WINDOWS_ID=$AMI_WINDOWS_ID"
