#!/usr/bin/env bash
set -euo pipefail
mkdir -p submissions

# Task 16: Verify current Code Engine project
{
  echo "$ ibmcloud ce project current"
  ibmcloud ce project current
} | tee submissions/deploy-getpic-1

# Task 17: Deploy Pictures microservice to Code Engine
read -rp "Enter your public GitHub URL for Back-End-Development-Pictures: " REPO_URL
{
  echo "$ ibmcloud ce app create --name pictures --build-source $REPO_URL --strategy dockerfile --port 8080"
  ibmcloud ce app create --name pictures --build-source "$REPO_URL" --strategy dockerfile --port 8080
} | tee submissions/deploy-getpic-2
