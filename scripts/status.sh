#!/bin/bash

# Script untuk cek status cluster dan resources

echo "🔍 Kubernetes Cluster Status"
echo "======================================"
echo ""

# Cluster info
echo "📊 Cluster Info:"
kubectl cluster-info | head -n 2
echo ""

# Nodes
echo "🖥️  Nodes:"
kubectl get nodes
echo ""

# Pods
echo "🐳 Pods:"
kubectl get pods -o wide
echo ""

# Services
echo "🌐 Services:"
kubectl get svc
echo ""

# Deployments
echo "📦 Deployments:"
kubectl get deployments
echo ""

# Ingress
if kubectl get ingress &> /dev/null; then
    echo "🔀 Ingress:"
    kubectl get ingress
    echo ""
fi

# HPA
if kubectl get hpa &> /dev/null; then
    echo "📈 HPA:"
    kubectl get hpa
    echo ""
fi

# CronJobs
if kubectl get cronjobs &> /dev/null; then
    echo "⏰ CronJobs:"
    kubectl get cronjobs
    echo ""
fi

# PV & PVC
if kubectl get pv,pvc &> /dev/null; then
    echo "💾 Storage:"
    kubectl get pv,pvc
    echo ""
fi

# Resource usage (if metrics-server available)
if kubectl top nodes &> /dev/null; then
    echo "📊 Resource Usage:"
    echo "Nodes:"
    kubectl top nodes
    echo ""
    echo "Pods:"
    kubectl top pods
    echo ""
fi

echo "======================================"
echo "✅ Status check completed!"
