#!/bin/bash
# create_alb.sh
REGION="us-east-1"
VPC_ID="vpc-03c7b06913a30e157"
SUBNET_A="subnet-0eacec5932c9dc2f6"
SUBNET_B="subnet-011ad6c8c5a2387b1"
SG_ID="sg-03975b4b792080015"
INSTANCE_LINUX="i-02e8d48666250ab82"
INSTANCE_WINDOWS="i-0aeddcd98f102d8c8"

echo "Creando Target Group..."
TG_ARN=$(aws elbv2 create-target-group \
  --region "$REGION" \
  --name mosco-retail-tg \
  --protocol HTTP \
  --port 80 \
  --vpc-id "vpc-03c7b06913a30e157" \
  --target-type instance \
  --health-check-protocol HTTP \
  --query 'TargetGroups[0].TargetGroupArn' \
  --output text)

echo "Target Group creado: $TG_ARN"

echo "Registrando instancias en el Target Group..."
aws elbv2 register-targets \
  --region "$REGION" \
  --target-group-arn "$TG_ARN" \
  --targets Id="$INSTANCE_LINUX" Id="$INSTANCE_WINDOWS"

echo "Creando Application Load Balancer..."
ALB_ARN=$(aws elbv2 create-load-balancer \
  --region "$REGION" \
  --name mosco-retail-alb \
  --subnets "$SUBNET_A" "$SUBNET_B" \
  --security-groups "$SG_ID" \
  --scheme internet-facing \
  --type application \
  --query 'LoadBalancers[0].LoadBalancerArn' \
  --output text)

echo "ALB creado: $ALB_ARN"

echo "Creando Listener (puerto 80 -> Target Group)..."
aws elbv2 create-listener \
  --region "$REGION" \
  --load-balancer-arn "$ALB_ARN" \
  --protocol HTTP \
  --port 80 \
  --default-actions Type=forward,TargetGroupArn="$TG_ARN"

echo "Listo. Revisa la consola EC2 > Load Balancers para obtener el DNS público."#!/bin/bash
# (pega aquí todo el contenido del script de arriba, ya con tus valores reales >


