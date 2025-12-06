#!/bin/bash

# Script untuk port forwarding services

SERVICE=$1
PORT=${2:-8080}

if [ -z "$SERVICE" ]; then
    echo "Usage: ./scripts/port-forward.sh <service-name> [local-port]"
    echo ""
    echo "Available services:"
    kubectl get svc --no-headers | awk '{print "  - " $1}'
    exit 1
fi

# Get service port
SERVICE_PORT=$(kubectl get svc $SERVICE -o jsonpath='{.spec.ports[0].port}' 2>/dev/null)

if [ -z "$SERVICE_PORT" ]; then
    echo "❌ Service '$SERVICE' not found!"
    echo ""
    echo "Available services:"
    kubectl get svc --no-headers | awk '{print "  - " $1}'
    exit 1
fi

echo "🔌 Port forwarding $SERVICE..."
echo "   Local: http://localhost:$PORT"
echo "   Remote: $SERVICE:$SERVICE_PORT"
echo ""
echo "Press Ctrl+C to stop"
echo ""

kubectl port-forward service/$SERVICE $PORT:$SERVICE_PORT
