# OpenShift Deployment Script for Back-End-Development-Songs
# Ensure MongoDB is already deployed in OpenShift (Tasks 18 & 19) and you are logged in with `oc login`.

$ErrorActionPreference = "Stop"
New-Item -ItemType Directory -Force -Path "submissions" | Out-Null

$REPO_URL = Read-Host "Enter your public GitHub URL for Back-End-Development-Songs"
$MONGO_USER = Read-Host "Enter MONGODB_USERNAME"
$MONGO_PASS = Read-Host "Enter MONGODB_PASSWORD"

# Task 20: Create Songs app in OpenShift
$cmd1 = "$ oc new-app $REPO_URL --name=songs -e MONGODB_SERVICE=mongodb -e MONGODB_USERNAME=$MONGO_USER -e MONGODB_PASSWORD=*** -e MONGODB_DATABASE=songs"
$cmd1 | Out-File -FilePath "submissions\deploy-getsong-3" -Encoding utf8
oc new-app $REPO_URL --name=songs -e MONGODB_SERVICE=mongodb -e MONGODB_USERNAME=$MONGO_USER -e MONGODB_PASSWORD=$MONGO_PASS -e MONGODB_DATABASE=songs | Tee-Object -FilePath "submissions\deploy-getsong-3" -Append

# Task 21: Expose Songs service
"$ oc expose svc/songs" | Out-File -FilePath "submissions\deploy-getsong-4" -Encoding utf8
oc expose svc/songs | Tee-Object -FilePath "submissions\deploy-getsong-4" -Append
oc get routes songs | Tee-Object -FilePath "submissions\deploy-getsong-4" -Append
