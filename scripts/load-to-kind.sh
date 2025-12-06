#!/bin/bash

# Script untuk load Docker images ke Kind cluster

set -e

CLUSTER_NAME=${KIND_CLUSTER_NAME:-"k8s-learning"}

echo "📤 Loading images to Kind cluster: $CLUSTER_NAME"
echo ""

# Check if Kind cluster exists
if ! kind get clusters | grep -q "^$CLUSTER_NAME$"; then
    echo "❌ Kind cluster '$CLUSTER_NAME' not found!"
    echo "   Create cluster first: kind create cluster --config cluster/kind-config.yaml"
    exit 1
fi

# Backend services
echo "📦 Loading Backend Services..."
kind load docker-image fastapi-notes-service:latest --name $CLUSTER_NAME
kind load docker-image go-report-service:latest --name $CLUSTER_NAME
kind load docker-image laravel-user-service:latest --name $CLUSTER_NAME
kind load docker-image nestjs-task-service:latest --name $CLUSTER_NAME

# Frontend services
echo ""
echo "🎨 Loading Frontend Services..."
kind load docker-image nextjs-task-ui:latest --name $CLUSTER_NAME
kind load docker-image react-user-ui:latest --name $CLUSTER_NAME
kind load docker-image nuxt-report-ui:latest --name $CLUSTER_NAME
kind load docker-image vue-notes-ui:latest --name $CLUSTER_NAME

echo ""
echo "✅ All images loaded to Kind!"
echo ""
echo "💡 Next step: Deploy to Kubernetes"
echo "   cd study-cases/01-basic-deploy"
echo "   kubectl apply -f ."
