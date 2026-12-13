#!/usr/bin/env bash
set -euo pipefail
mkdir -p submissions

read -rp "Enter your public GitHub URL for Back-End-Development-Songs: " REPO_URL
read -rp "Enter MONGODB_USERNAME: " MONGO_USER
read -rsp "Enter MONGODB_PASSWORD: " MONGO_PASS
echo

# Task 20: Create Songs app in OpenShift
{
  echo "$ oc new-app $REPO_URL --name=songs -e MONGODB_SERVICE=mongodb -e MONGODB_USERNAME=$MONGO_USER -e MONGODB_PASSWORD=*** -e MONGODB_DATABASE=songs"
  oc new-app "$REPO_URL" --name=songs \
    -e MONGODB_SERVICE=mongodb \
    -e MONGODB_USERNAME="$MONGO_USER" \
    -e MONGODB_PASSWORD="$MONGO_PASS" \
    -e MONGODB_DATABASE=songs
} | tee submissions/deploy-getsong-3

# Task 21: Expose Songs service
{
  echo "$ oc expose svc/songs"
  oc expose svc/songs
  oc get routes songs
} | tee submissions/deploy-getsong-4
