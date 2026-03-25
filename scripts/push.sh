#!/bin/bash

# Push Docker images to Azure Container Registry

set -e

# Set your ACR name here
ACR_NAME="youracrname"

echo "Pushing images to ACR: $ACR_NAME..."

# Login to ACR (you may need to run 'az acr login -n $ACR_NAME' first)
echo "Make sure you are logged in to ACR"

# Tag and push API
echo "Pushing API image..."
docker tag aks-api:latest $ACR_NAME.azurecr.io/aks-api:latest
docker push $ACR_NAME.azurecr.io/aks-api:latest

# Tag and push Frontend
echo "Pushing Frontend image..."
docker tag aks-frontend:latest $ACR_NAME.azurecr.io/aks-frontend:latest
docker push $ACR_NAME.azurecr.io/aks-frontend:latest

# Tag and push Auth
echo "Pushing Auth image..."
docker tag aks-auth:latest $ACR_NAME.azurecr.io/aks-auth:latest
docker push $ACR_NAME.azurecr.io/aks-auth:latest

echo "All images pushed successfully!"