# IBM Code Engine Deployment Script for Back-End-Development-Pictures
# Run after logging into IBM Cloud: ibmcloud login && ibmcloud target -g <resource-group>

$ErrorActionPreference = "Stop"
New-Item -ItemType Directory -Force -Path "submissions" | Out-Null

# Task 16: Verify current Code Engine project
"$ ibmcloud ce project current" | Out-File -FilePath "submissions\deploy-getpic-1" -Encoding utf8
ibmcloud ce project current | Tee-Object -FilePath "submissions\deploy-getpic-1" -Append

# Task 17: Deploy Pictures microservice to Code Engine
$REPO_URL = Read-Host "Enter your public GitHub URL for Back-End-Development-Pictures"
$cmd = "$ ibmcloud ce app create --name pictures --build-source $REPO_URL --strategy dockerfile --port 8080"
$cmd | Out-File -FilePath "submissions\deploy-getpic-2" -Encoding utf8
ibmcloud ce app create --name pictures --build-source $REPO_URL --strategy dockerfile --port 8080 | Tee-Object -FilePath "submissions\deploy-getpic-2" -Append
