# Minikube Setup Guide

## Installation

Jika belum install, ikuti guide di: https://minikube.sigs.k8s.io/docs/start/

## Start Minikube

### Recommended Configuration

```bash
minikube start \
  --cpus=4 \
  --memory=8192 \
  --disk-size=20g \
  --driver=docker
```

### Minimal Configuration

```bash
minikube start --cpus=2 --memory=4096
```

## Enable Required Addons

```bash
# Ingress Controller (untuk study case 02)
minikube addons enable ingress

# Metrics Server (untuk study case 03 - autoscaling)
minikube addons enable metrics-server

# Dashboard (optional, untuk monitoring visual)
minikube addons enable dashboard
```

## Useful Commands

### Cluster Management

```bash
# Start cluster
minikube start

# Stop cluster
minikube stop

# Delete cluster
minikube delete

# Status
minikube status

# SSH ke node
minikube ssh
```

### Docker Integration

```bash
# Use Minikube's Docker daemon
eval $(minikube docker-env)

# Kembali ke Docker daemon lokal
eval $(minikube docker-env -u)

# Load image ke Minikube
minikube image load <image-name>:<tag>

# List images di Minikube
minikube image ls
```

### Networking

```bash
# Get Minikube IP
minikube ip

# Access service via NodePort
minikube service <service-name>

# Tunnel untuk LoadBalancer services
minikube tunnel
```

### Dashboard

```bash
# Open Kubernetes Dashboard
minikube dashboard

# Get dashboard URL
minikube dashboard --url
```

### Addons

```bash
# List available addons
minikube addons list

# Enable addon
minikube addons enable <addon-name>

# Disable addon
minikube addons disable <addon-name>
```

## Troubleshooting

### Minikube Won't Start

```bash
# Delete dan start ulang
minikube delete
minikube start
```

### Out of Resources

```bash
# Increase resources
minikube stop
minikube delete
minikube start --cpus=4 --memory=8192
```

### Images Not Found

```bash
# Pastikan image sudah di-load
minikube image ls | grep <image-name>

# Load image jika belum ada
minikube image load <image-name>:latest
```

### Ingress Not Working

```bash
# Pastikan ingress addon enabled
minikube addons enable ingress

# Cek ingress controller
kubectl get pods -n ingress-nginx

# Restart ingress
minikube addons disable ingress
minikube addons enable ingress
```

### Metrics Server Not Working

```bash
# Enable metrics-server
minikube addons enable metrics-server

# Tunggu beberapa saat, lalu cek
kubectl top nodes
kubectl top pods
```

## Resource Limits

Minikube berjalan di dalam VM/container, jadi punya resource limits:

- **CPU**: Sesuaikan dengan CPU host kamu
- **Memory**: Minimal 4GB, recommended 8GB
- **Disk**: Minimal 20GB untuk images & volumes

## Tips

1. **Gunakan Docker driver** - Lebih cepat dan stabil
2. **Enable addons sebelum deploy** - Ingress & metrics-server
3. **Load images setelah build** - Jangan lupa `minikube image load`
4. **Gunakan `minikube tunnel`** - Untuk akses LoadBalancer services
5. **Monitor resources** - `kubectl top nodes` dan `kubectl top pods`

## Next Steps

Setelah Minikube ready:

1. Build Docker images: `./scripts/build-images.sh`
2. Load ke Minikube: `./scripts/load-to-minikube.sh`
3. Mulai study case: `cd study-cases/01-basic-deploy`
