#!/bin/bash

# Build Docker images for all services

set -e

echo "Building Docker images..."

# API service
echo "Building API image..."
docker build -t aks-api:latest ./app/api/

# Frontend service
echo "Building Frontend image..."
docker build -t aks-frontend:latest ./app/frontend/

# Auth service
echo "Building Auth image..."
docker build -t aks-auth:latest ./app/auth/

echo "All images built successfully!"