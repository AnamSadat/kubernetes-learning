# Study Case 02: Ingress Routing

## 🎯 Tujuan Pembelajaran

Memahami routing HTTP di Kubernetes:

- **Ingress** - HTTP/HTTPS routing
- **Ingress Controller** - Implementasi Ingress (nginx)
- **Path-based routing** - Route berdasarkan URL path
- **Host-based routing** - Route berdasarkan domain

## 📚 Konsep

### Ingress

Ingress adalah API object yang mengelola external access ke services, biasanya HTTP/HTTPS. Ingress bisa provide:

- Load balancing
- SSL termination
- Name-based virtual hosting

### Ingress Controller

Ingress Controller adalah implementasi dari Ingress. Minikube menggunakan nginx-ingress-controller.

## 🚀 Deploy

### 1. Enable Ingress Addon

```bash
minikube addons enable ingress
```

Tunggu sampai ingress controller ready:

```bash
kubectl get pods -n ingress-nginx
```

### 2. Build & Load Images

```bash
# FastAPI Notes Service
cd templates/backend/fastapi-notes-service
docker build -t fastapi-notes-service:latest .
minikube image load fastapi-notes-service:latest
cd ../../..

# Go Report Service
cd templates/backend/go-report-service
docker build -t go-report-service:latest .
minikube image load go-report-service:latest
cd ../../..
```

### 3. Deploy Services

```bash
kubectl apply -f study-cases/02-ingress-routing/
```

### 4. Cek Status

```bash
# Cek pods
kubectl get pods

# Cek services
kubectl get svc

# Cek ingress
kubectl get ingress
```

### 5. Get Ingress IP

```bash
kubectl get ingress api-ingress -o jsonpath='{.status.loadBalancer.ingress[0].ip}'
```

Atau gunakan Minikube IP:

```bash
minikube ip
```

### 6. Update /etc/hosts

Tambahkan ke `/etc/hosts`:

```bash
# Get Minikube IP
MINIKUBE_IP=$(minikube ip)

# Add to /etc/hosts (Linux/Mac)
echo "$MINIKUBE_IP api.local" | sudo tee -a /etc/hosts

# Windows: Edit C:\Windows\System32\drivers\etc\hosts
# Tambahkan: <minikube-ip> api.local
```

## 🧪 Testing

### Test Notes Service

```bash
# Health check
curl http://api.local/notes/health

# Create note
curl -X POST http://api.local/notes/notes \
  -H "Content-Type: application/json" \
  -d '{
    "title": "Ingress Test",
    "content": "Testing Ingress routing",
    "tags": ["ingress", "k8s"]
  }'

# Get all notes
curl http://api.local/notes/notes

# API docs
# Open browser: http://api.local/notes/docs
```

### Test Report Service

```bash
# Health check
curl http://api.local/reports/health

# Generate report
curl -X POST http://api.local/reports/report \
  -H "Content-Type: application/json" \
  -d '{
    "items": [10, 20, 30, 40, 50],
    "iterations": 1000000
  }'
```

### Test Path Routing

```bash
# Notes service (path: /notes/*)
curl http://api.local/notes/health

# Report service (path: /reports/*)
curl http://api.local/reports/health
```

## 📊 Monitoring

```bash
# Watch ingress
kubectl get ingress -w

# Ingress details
kubectl describe ingress api-ingress

# Ingress controller logs
kubectl logs -n ingress-nginx -l app.kubernetes.io/name=ingress-nginx
```

## 🔍 Explore

### Lihat Ingress Rules

```bash
kubectl describe ingress api-ingress
```

### Test dari dalam Cluster

```bash
# Run temporary pod
kubectl run curl --image=curlimages/curl -it --rm -- sh

# Dari dalam pod
curl http://notes-service/health
curl http://report-service/health
```

### Modify Ingress

Edit `ingress.yaml` dan apply ulang:

```bash
kubectl apply -f study-cases/02-ingress-routing/ingress.yaml
```

## 🧹 Cleanup

```bash
kubectl delete -f study-cases/02-ingress-routing/

# Remove from /etc/hosts
sudo sed -i '/api.local/d' /etc/hosts
```

## 🐛 Troubleshooting

### Ingress Not Working

```bash
# Cek ingress controller
kubectl get pods -n ingress-nginx

# Restart ingress
minikube addons disable ingress
minikube addons enable ingress
```

### 404 Not Found

```bash
# Cek ingress rules
kubectl describe ingress api-ingress

# Cek service endpoints
kubectl get endpoints notes-service
kubectl get endpoints report-service
```

### DNS Not Resolving

```bash
# Cek /etc/hosts
cat /etc/hosts | grep api.local

# Atau gunakan IP langsung
curl http://$(minikube ip)/notes/health
```

## 📝 Key Takeaways

1. **Ingress** mengelola HTTP routing ke services
2. **Path-based routing** route berdasarkan URL path
3. **Ingress Controller** (nginx) implementasi Ingress
4. **Service type ClusterIP** cukup untuk Ingress
5. **Host-based routing** bisa pakai domain berbeda

## 🎓 Next Steps

Lanjut ke **03-auto-scaling** untuk belajar Horizontal Pod Autoscaler (HPA).
