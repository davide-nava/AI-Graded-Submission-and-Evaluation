# Kubernetes & Docker Deployment Script for Back-end-Development-Capstone

$ErrorActionPreference = "Stop"
New-Item -ItemType Directory -Force -Path "submissions" | Out-Null

$ICR_NAMESPACE = Read-Host "Enter your IBM Container Registry namespace (e.g. sn-labs-username)"
$IMAGE_TAG = "us.icr.io/$ICR_NAMESPACE/djangoapp:latest"

# Task 23: Run Django migrations
Push-Location "Back-end-Development-Capstone"
"$ python manage.py migrate" | Out-File -FilePath "..\submissions\django-songs-photos-migrate" -Encoding utf8
.\.venv\Scripts\python.exe manage.py migrate | Tee-Object -FilePath "..\submissions\django-songs-photos-migrate" -Append

# Task 24: Build Docker image
"$ docker build -t $IMAGE_TAG ." | Out-File -FilePath "..\submissions\deploy-getdjango-1" -Encoding utf8
docker build -t $IMAGE_TAG . | Tee-Object -FilePath "..\submissions\deploy-getdjango-1" -Append
docker push $IMAGE_TAG

# Task 25: Apply Kubernetes deployment
"$ kubectl apply -f deployment.yaml" | Out-File -FilePath "..\submissions\deploy-getdjango-3" -Encoding utf8
kubectl apply -f deployment.yaml | Tee-Object -FilePath "..\submissions\deploy-getdjango-3" -Append
Pop-Location
