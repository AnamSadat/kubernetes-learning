# Quick Start Guide

Panduan cepat untuk mulai belajar Kubernetes dengan project ini.

## Prerequisites

- ✅ Docker Desktop atau Docker Engine
- ✅ Minikube (sudah terinstall)
- ✅ kubectl

## Setup (5 menit)

### 1. Start Minikube

```bash
minikube start --cpus=4 --memory=8192
```

### 2. Enable Addons

```bash
minikube addons enable ingress
minikube addons enable metrics-server
```

### 3. Verify Cluster

```bash
kubectl cluster-info
kubectl get nodes
```

## Build Images (10-15 menit)

### Option 1: Build Semua (Recommended)

```bash
./scripts/build-images.sh
```

### Option 2: Build Satu per Satu

```bash
# Backend
cd templates/backend/fastapi-notes-service
docker build -t fastapi-notes-service:latest .
cd ../../..

cd templates/backend/go-report-service
docker build -t go-report-service:latest .
cd ../../..

# ... dan seterusnya
```

## Load Images ke Minikube (5 menit)

```bash
./scripts/load-to-minikube.sh
```

Verify:

```bash
minikube image ls | grep -E '(fastapi|go-report|laravel|nestjs)'
```

## Mulai Belajar!

### Study Case 01: Basic Deploy

```bash
cd study-cases/01-basic-deploy
kubectl apply -f .
kubectl get pods -w
```

Test:

```bash
kubectl port-forward service/notes-service 8080:80
curl http://localhost:8080/health
```

Baca README lengkap:

```bash
cat study-cases/01-basic-deploy/README.md
```

## Learning Path

Ikuti study cases secara berurutan:

1. **01-basic-deploy** - Deploy pertama (15 menit)
2. **02-ingress-routing** - HTTP routing (20 menit)
3. **03-auto-scaling** - HPA (25 menit)
4. **04-persistent-storage** - Database persistence (20 menit)
5. **05-rolling-update** - Zero-downtime updates (20 menit)
6. **06-cronjob** - Scheduled jobs (15 menit)
7. **07-monitoring** - Metrics & logs (20 menit)

Total: ~2.5 jam

## Useful Commands

```bash
# Cek status
kubectl get all

# Logs
kubectl logs -f <pod-name>

# Port forward
kubectl port-forward service/<service-name> 8080:80

# Cleanup
./scripts/cleanup.sh

# Atau cleanup specific study case
kubectl delete -f study-cases/01-basic-deploy/
```

## Troubleshooting

### Minikube Won't Start

```bash
minikube delete
minikube start --cpus=4 --memory=8192
```

### Image Not Found

```bash
# Load ulang
minikube image load <image-name>:latest

# Verify
minikube image ls | grep <image-name>
```

### Pod Stuck in Pending

```bash
kubectl describe pod <pod-name>
kubectl get events --sort-by=.metadata.creationTimestamp
```

## Next Steps

Setelah selesai semua study cases:

1. Experiment dengan kombinasi services
2. Deploy full-stack app (frontend + backend + database)
3. Explore Helm untuk package management
4. Learn about production best practices

## Resources

- [Kubernetes Docs](https://kubernetes.io/docs/)
- [kubectl Cheat Sheet](cluster/kubectl-cheatsheet.md)
- [Minikube Setup](cluster/minikube-setup.md)

## Need Help?

Setiap study case punya README.md lengkap dengan:

- Konsep yang dipelajari
- Step-by-step instructions
- Testing scenarios
- Troubleshooting guide

Happy Learning! 🚀
