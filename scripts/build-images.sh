#!/bin/bash

# Script untuk build semua Docker images

set -e

echo "🔨 Building Docker images..."
echo ""

# Backend services
echo "📦 Building Backend Services..."

echo "  → FastAPI Notes Service"
cd templates/backend/fastapi-notes-service
docker build -t fastapi-notes-service:latest . -q
cd ../../..

echo "  → Go Report Service"
cd templates/backend/go-report-service
docker build -t go-report-service:latest . -q
cd ../../..

echo "  → Laravel User Service"
cd templates/backend/laravel-user-service
docker build -t laravel-user-service:latest . -q
cd ../../..

echo "  → NestJS Task Service"
cd templates/backend/nestjs-task-service
docker build -t nestjs-task-service:latest . -q
cd ../../..

# Frontend services
echo ""
echo "🎨 Building Frontend Services..."

echo "  → Next.js Task UI"
cd templates/frontend/nextjs-task-ui
docker build -t nextjs-task-ui:latest . -q
cd ../../..

echo "  → React User UI"
cd templates/frontend/react-user-ui
docker build -t react-user-ui:latest . -q
cd ../../..

echo "  → Nuxt Report UI"
cd templates/frontend/nuxt-report-ui
docker build -t nuxt-report-ui:latest . -q
cd ../../..

echo "  → Vue Notes UI"
cd templates/frontend/vue-notes-ui
docker build -t vue-notes-ui:latest . -q
cd ../../..

echo ""
echo "✅ All images built successfully!"
echo ""
echo "📋 Built images:"
docker images | grep -E "(fastapi-notes-service|go-report-service|laravel-user-service|nestjs-task-service|nextjs-task-ui|react-user-ui|nuxt-report-ui|vue-notes-ui)"
echo ""
echo "💡 Next step: Load images to Minikube"
echo "   Run: ./scripts/load-to-minikube.sh"
