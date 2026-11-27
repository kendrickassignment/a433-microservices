#!/bin/bash

# Build the application image with the item-app:v1 tag
docker build -t item-app:v1 .

# Display the available Docker images
docker images

# Tag the local image for GitHub Container Registry
docker tag item-app:v1 ghcr.io/kendrickassignment/item-app:v1

# Log in to GitHub Container Registry
# Enter your GitHub Personal Access Token when prompted for a password
docker login ghcr.io -u kendrickassignment

# Push the image to GitHub Container Registry
docker push ghcr.io/kendrickassignment/item-app:v1