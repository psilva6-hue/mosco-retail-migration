#!/bin/bash
# migrate_amis.sh
SOURCE_REGION="us-east-1"
DEST_REGION="us-west-2"
AMI_LINUX_ID="ami-0220e42a276200db5"
AMI_WINDOWS_ID="ami-004fdaab069b8407b"

echo "Copiando AMI Linux a $DEST_REGION..."
NEW_AMI_LINUX=$(aws ec2 copy-image \
  --region "$DEST_REGION" \
  --source-region "$SOURCE_REGION" \
  --source-image-id "$AMI_LINUX_ID" \
  --name "MoscoRetail-Linux-Migrada" \
  --query 'ImageId' \
  --output text)

echo "Copiando AMI Windows a $DEST_REGION..."
NEW_AMI_WINDOWS=$(aws ec2 copy-image \
  --region "$DEST_REGION" \
  --source-region "$SOURCE_REGION" \
  --source-image-id "$AMI_WINDOWS_ID" \
  --name "MoscoRetail-Windows-Migrada" \
  --query 'ImageId' \
  --output text)

echo "Nueva AMI Linux en $DEST_REGION: $NEW_AMI_LINUX"
echo "Nueva AMI Windows en $DEST_REGION: $NEW_AMI_WINDOWS"
echo "Espera a que el estado sea 'available' antes de lanzar instancias."
