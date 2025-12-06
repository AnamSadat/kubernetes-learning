#!/bin/bash

# Script untuk test semua services yang running

set -e

echo "🧪 Testing Kubernetes Services"
echo "======================================"
echo ""

# Function to test service
test_service() {
    local service=$1
    local path=${2:-"/health"}
    local port=${3:-8080}
    
    echo "Testing $service..."
    
    # Check if service exists
    if ! kubectl get svc $service &> /dev/null; then
        echo "  ⚠️  Service not found"
        return
    fi
    
    # Port forward in background
    kubectl port-forward service/$service $port:80 &> /dev/null &
    PID=$!
    
    # Wait for port forward to be ready
    sleep 2
    
    # Test endpoint
    if curl -s -f http://localhost:$port$path &> /dev/null; then
        echo "  ✅ OK"
    else
        echo "  ❌ Failed"
    fi
    
    # Kill port forward
    kill $PID 2> /dev/null || true
    
    # Wait a bit before next test
    sleep 1
}

# Test services
test_service "notes-service" "/health" 8080
test_service "report-service" "/health" 8081
test_service "user-service" "/up" 8082
test_service "task-service" "/health" 8083

echo ""
echo "======================================"
echo "✅ Testing completed!"
echo ""
echo "💡 For detailed testing, use:"
echo "   ./scripts/port-forward.sh <service-name>"
echo "   curl http://localhost:8080/<endpoint>"
