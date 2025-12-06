#!/bin/bash

# Script untuk cleanup semua Kubernetes resources

set -e

echo "🧹 Cleaning up Kubernetes resources..."
echo ""

# Function to delete resources if they exist
delete_if_exists() {
    local resource_type=$1
    local namespace=${2:-default}
    
    if kubectl get $resource_type -n $namespace &> /dev/null; then
        echo "  → Deleting $resource_type in namespace $namespace"
        kubectl delete $resource_type --all -n $namespace --ignore-not-found=true
    fi
}

# Delete from all study cases
for dir in study-cases/*/; do
    if [ -d "$dir" ] && [ "$(basename $dir)" != ".gitkeep" ]; then
        echo "📁 Cleaning $(basename $dir)..."
        kubectl delete -f "$dir" --ignore-not-found=true 2>/dev/null || true
    fi
done

echo ""
echo "🗑️  Deleting all resources in default namespace..."
delete_if_exists "deployments"
delete_if_exists "services"
delete_if_exists "ingress"
delete_if_exists "configmaps"
delete_if_exists "secrets"
delete_if_exists "pvc"
delete_if_exists "pv"
delete_if_exists "hpa"
delete_if_exists "cronjobs"
delete_if_exists "jobs"

echo ""
echo "✅ Cleanup completed!"
echo ""
echo "📋 Remaining resources:"
kubectl get all
echo ""
echo "💡 To completely reset Minikube:"
echo "   minikube delete"
echo "   minikube start"
