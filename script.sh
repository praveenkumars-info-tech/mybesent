#!/bin/bash

# ───────────────────────────────────────────────
# script.sh - Docker Build, Push & Run Pipeline
# Repo: mybesant
# ───────────────────────────────────────────────

set -e  # Exit immediately if any command fails

# ── CONFIG (change only this section) ──────────
DOCKERHUB_USERNAME="praveenkumar2204"   # <- replace with your DockerHub username
IMAGE_NAME="mybesant-webserver"
TAG="latest"
CONTAINER_NAME="mybesant-app"
HOST_PORT=8080
CONTAINER_PORT=80
# ───────────────────────────────────────────────

FULL_IMAGE="${DOCKERHUB_USERNAME}/${IMAGE_NAME}:${TAG}"

echo "=========================================="
echo " mybesant Docker Pipeline"
echo "=========================================="

# Step 1: Login to DockerHub
echo ""
echo "[1/4] Logging in to DockerHub..."
docker login --username "$DOCKERHUB_USERNAME"

# Step 2: Build Docker image from Dockerfile
echo ""
echo "[2/4] Building image: $FULL_IMAGE"
docker build -t "$FULL_IMAGE" .
echo "Image built successfully."

# Step 3: Push image to DockerHub
echo ""
echo "[3/4] Pushing image to DockerHub..."
docker push "$FULL_IMAGE"
echo "Image pushed successfully."

# Step 4: Stop & remove old container (if any), then run fresh
echo ""
echo "[4/4] Starting container..."
docker stop "$CONTAINER_NAME" 2>/dev/null || true
docker rm   "$CONTAINER_NAME" 2>/dev/null || true

docker run -d \
  --name "$CONTAINER_NAME" \
  -p "${HOST_PORT}:${CONTAINER_PORT}" \
  "$FULL_IMAGE"

echo ""
echo "=========================================="
echo " Done! Container is running."
echo " Open: http://localhost:${HOST_PORT}"
echo "=========================================="
