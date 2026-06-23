#!/bin/bash
# deploy_linux.sh
# Despliega automáticamente una instancia Linux para MoscoRetail

REGION="us-east-1"
AMI_ID="ami-08f44e8eca9095668"
INSTANCE_TYPE="t2.micro"
KEY_NAME="mosco-retail-key"
SECURITY_GROUP_ID="sg-03975b4b792080015"
SUBNET_ID="subnet-0eacec5932c9dc2f6"
TAG_NAME="MoscoRetail-Linux-01"

echo "Creando instancia Linux en $REGION..."

aws ec2 run-instances \
  --region "$REGION" \
  --image-id "$AMI_ID" \
  --instance-type "$INSTANCE_TYPE" \
  --key-name "$KEY_NAME" \
  --security-group-ids "$SECURITY_GROUP_ID" \
  --subnet-id "$SUBNET_ID" \
  --associate-public-ip-address \
  --tag-specifications "ResourceType=instance,Tags=[{Key=Name,Value=$TAG_NAME},{Key=Proyecto,Value=MoscoRetail},{Key=SO,Value=Linux}]" \
  --user-data '#!/bin/bash
yum update -y
yum install -y httpd
systemctl enable httpd
systemctl start httpd
echo "<h1>MoscoRetail - Servidor Linux activo</h1>" > /var/www/html/index.html' \
  --output json

echo "Instancia Linux solicitada. Revisa la consola EC2 para confirmar estado 'running'."
