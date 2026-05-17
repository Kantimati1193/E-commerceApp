#!/bin/bash

# Image name
IMAGE_NAME="devops-app"

echo "Building Docker image..."

docker build -t $IMAGE_NAME .

echo "Docker image built successfully!"