#!/bin/bash

# Container & image name
CONTAINER_NAME="devops-container"
IMAGE_NAME="devops-app"

echo "Stopping existing container..."

docker stop $CONTAINER_NAME || true
docker rm $CONTAINER_NAME || true

echo "Deploying new container..."

docker run -d \
  --name $CONTAINER_NAME \
  -p 80:80 \
  $IMAGE_NAME

echo "Application deployed successfully!"