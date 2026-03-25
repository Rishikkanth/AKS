#!/bin/bash

# Cleanup Kubernetes resources

set -e

echo "Starting cleanup..."

# Delete services and deployments
echo "Deleting deployments and services..."
kubectl delete -f k8s/api/ --ignore-not-found=true
kubectl delete -f k8s/frontend/ --ignore-not-found=true
kubectl delete -f k8s/auth/ --ignore-not-found=true

# Delete ingress and scaling
echo "Deleting ingress and scaling..."
kubectl delete -f k8s/ingress/ --ignore-not-found=true
kubectl delete -f k8s/scaling/ --ignore-not-found=true

# Delete configurations
echo "Deleting configurations..."
kubectl delete -f k8s/config/ --ignore-not-found=true
kubectl delete -f k8s/security/ --ignore-not-found=true

# Delete namespace (this will remove everything in it)
echo "Deleting namespace..."
kubectl delete -f k8s/base/ --ignore-not-found=true

echo "Cleanup completed!"
echo "Note: This script deletes the entire namespace. Make sure you have backups if needed."