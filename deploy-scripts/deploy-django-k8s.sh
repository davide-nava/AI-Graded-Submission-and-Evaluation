#!/usr/bin/env bash
set -euo pipefail
mkdir -p submissions

read -rp "Enter your IBM Container Registry namespace (e.g. sn-labs-username): " ICR_NAMESPACE
IMAGE_TAG="us.icr.io/$ICR_NAMESPACE/djangoapp:latest"

cd Back-end-Development-Capstone

# Task 23: Run Django migrations
{
  echo "$ python manage.py migrate"
  python manage.py migrate
} | tee ../submissions/django-songs-photos-migrate

# Task 24: Build Docker image
{
  echo "$ docker build -t $IMAGE_TAG ."
  docker build -t "$IMAGE_TAG" .
} | tee ../submissions/deploy-getdjango-1
docker push "$IMAGE_TAG"

# Task 25: Apply Kubernetes deployment
{
  echo "$ kubectl apply -f deployment.yaml"
  kubectl apply -f deployment.yaml
} | tee ../submissions/deploy-getdjango-3
