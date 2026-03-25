#!/bin/bash

# Deploy Kubernetes manifests

set -e

echo "Deploying to Kubernetes..."

# Apply base namespace
echo "Creating namespace..."
kubectl apply -f k8s/base/

# Apply configurations
echo "Applying configurations..."
kubectl apply -f k8s/config/
kubectl apply -f k8s/security/

# Deploy services
echo "Deploying services..."
kubectl apply -f k8s/api/
kubectl apply -f k8s/frontend/
kubectl apply -f k8s/auth/

# Apply ingress and scaling
echo "Applying ingress and scaling..."
kubectl apply -f k8s/ingress/
kubectl apply -f k8s/scaling/

echo "Deployment completed successfully!"
echo "Check status with: kubectl get pods -n aks-app"