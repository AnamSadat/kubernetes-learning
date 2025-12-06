#!/bin/bash

# Script untuk load Docker images ke Minikube

set -e

echo "📤 Loading images to Minikube..."
echo ""

# Check if Minikube is running
if ! minikube status &> /dev/null; then
    echo "❌ Minikube is not running!"
    echo "   Start Minikube first: minikube start"
    exit 1
fi

# Backend services
echo "📦 Loading Backend Services..."
minikube image load fastapi-notes-service:latest
minikube image load go-report-service:latest
minikube image load laravel-user-service:latest
minikube image load nestjs-task-service:latest

# Frontend services
echo ""
echo "🎨 Loading Frontend Services..."
minikube image load nextjs-task-ui:latest
minikube image load react-user-ui:latest
minikube image load nuxt-report-ui:latest
minikube image load vue-notes-ui:latest

echo ""
echo "✅ All images loaded to Minikube!"
echo ""
echo "📋 Verify images in Minikube:"
echo "   minikube image ls | grep -E '(fastapi|go-report|laravel|nestjs|nextjs|react|nuxt|vue)'"
echo ""
echo "💡 Next step: Deploy to Kubernetes"
echo "   cd study-cases/01-basic-deploy"
echo "   kubectl apply -f ."
