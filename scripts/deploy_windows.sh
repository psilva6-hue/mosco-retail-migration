#!/bin/bash
# deploy_windows.sh
# Despliega automáticamente una instancia Windows para MoscoRetail

REGION="us-east-1"
AMI_ID="ami-0ab5e8edee718de14"
INSTANCE_TYPE="t2.micro"
KEY_NAME="mosco-retail-key"
SECURITY_GROUP_ID="sg-03975b4b792080015"
SUBNET_ID="subnet-011ad6c8c5a2387b1"
TAG_NAME="MoscoRetail-Windows-01"

echo "Creando instancia Windows en $REGION..."

aws ec2 run-instances \
  --region "$REGION" \
  --image-id "$AMI_ID" \
  --instance-type "$INSTANCE_TYPE" \
  --key-name "$KEY_NAME" \
  --security-group-ids "$SECURITY_GROUP_ID" \
  --subnet-id "$SUBNET_ID" \
  --associate-public-ip-address \
  --tag-specifications "ResourceType=instance,Tags=[{Key=Name,Value=$TAG_NAME},{Key=Proyecto,Value=MoscoRetail},{Key=SO,Value=Windows}]" \
  --user-data '<powershell>
Install-WindowsFeature -Name Web-Server -IncludeManagementTools
Set-Content -Path C:\inetpub\wwwroot\index.html -Value "<h1>MoscoRetail - Servidor Windows activo</h1>"
</powershell>' \
  --output json

echo "Instancia Windows solicitada. El arranque tarda más que Linux (varios minutos)."
