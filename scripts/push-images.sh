#!/bin/bash

# Script untuk push Docker images ke registry
# Sesuaikan REGISTRY dengan Docker registry kamu

set -e

REGISTRY=${DOCKER_REGISTRY:-"localhost:5000"}

echo "📤 Pushing images to registry: $REGISTRY"
echo ""
echo "💡 Set custom registry: export DOCKER_REGISTRY=your-registry.com"
echo ""

# Function to tag and push
tag_and_push() {
    local image=$1
    echo "  → Tagging and pushing $image"
    docker tag $image:latest $REGISTRY/$image:latest
    docker push $REGISTRY/$image:latest
}

# Backend services
echo "📦 Pushing Backend Services..."
tag_and_push "fastapi-notes-service"
tag_and_push "go-report-service"
tag_and_push "laravel-user-service"
tag_and_push "nestjs-task-service"

# Frontend services
echo ""
echo "🎨 Pushing Frontend Services..."
tag_and_push "nextjs-task-ui"
tag_and_push "react-user-ui"
tag_and_push "nuxt-report-ui"
tag_and_push "vue-notes-ui"

echo ""
echo "✅ All images pushed successfully!"
echo ""
echo "📋 Pushed images:"
echo "   $REGISTRY/fastapi-notes-service:latest"
echo "   $REGISTRY/go-report-service:latest"
echo "   $REGISTRY/laravel-user-service:latest"
echo "   $REGISTRY/nestjs-task-service:latest"
echo "   $REGISTRY/nextjs-task-ui:latest"
echo "   $REGISTRY/react-user-ui:latest"
echo "   $REGISTRY/nuxt-report-ui:latest"
echo "   $REGISTRY/vue-notes-ui:latest"
