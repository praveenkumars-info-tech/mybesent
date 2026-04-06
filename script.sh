#!/bin/bash

IMAGE_NAME="praveenkumar2204/mybesant"
TAG="latest"

echo "Building Docker image: $IMAGE_NAME:$TAG"
docker build -t $IMAGE_NAME:$TAG .

echo "Logging into Docker Hub (you will be prompted for credentials)"
docker login

echo "Pushing image to Docker Hub"
docker push $IMAGE_NAME:$TAG

echo "Script finished."
