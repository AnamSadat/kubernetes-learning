# Study Case 03: Auto Scaling

## 🎯 Tujuan Pembelajaran

Memahami autoscaling di Kubernetes:

- **HPA (Horizontal Pod Autoscaler)** - Scale pods otomatis
- **Metrics Server** - Collect resource metrics
- **Resource Requests & Limits** - CPU/Memory management
- **Load Testing** - Generate load untuk trigger scaling

## 📚 Konsep

### Horizontal Pod Autoscaler (HPA)

HPA otomatis scale jumlah pods berdasarkan metrics (CPU, memory, atau custom metrics).

Formula:

```
desiredReplicas = ceil[currentReplicas * (currentMetricValue / targetMetricValue)]
```

### Metrics Server

Metrics Server collect resource metrics dari Kubelet dan expose via Metrics API untuk HPA.

### Resource Requests vs Limits

- **Requests**: Minimum resources yang dijamin
- **Limits**: Maximum resources yang bisa dipakai

## 🚀 Deploy

### 1. Enable Metrics Server

```bash
minikube addons enable metrics-server
```

Tunggu sampai ready:

```bash
kubectl get deployment metrics-server -n kube-system
```

Test metrics:

```bash
kubectl top nodes
kubectl top pods
```

### 2. Build & Load Image

```bash
cd templates/backend/go-report-service
docker build -t go-report-service:latest .
minikube image load go-report-service:latest
cd ../../..
```

### 3. Deploy Service & HPA

```bash
kubectl apply -f study-cases/03-auto-scaling/
```

### 4. Cek Status

```bash
# Cek pods
kubectl get pods

# Cek HPA
kubectl get hpa

# Watch HPA
kubectl get hpa -w
```

## 🧪 Testing

### Test Service

```bash
# Port forward
kubectl port-forward service/report-service 8080:80

# Test endpoint
curl -X POST http://localhost:8080/report \
  -H "Content-Type: application/json" \
  -d '{
    "items": [10, 20, 30, 40, 50],
    "iterations": 1000000
  }'
```

### Generate Load (Manual)

Terminal 1 - Watch HPA:

```bash
kubectl get hpa -w
```

Terminal 2 - Watch Pods:

```bash
kubectl get pods -w
```

Terminal 3 - Generate Load:

```bash
# Light load
for i in {1..50}; do
  curl -X POST http://$(minikube ip):30081/report \
    -H "Content-Type: application/json" \
    -d '{"items":[1,2,3,4,5],"iterations":2000000}' &
done
```

### Generate Load (Automated)

```bash
# Deploy load generator
kubectl apply -f study-cases/03-auto-scaling/load-generator.yaml

# Watch scaling
kubectl get hpa -w
```

Stop load generator:

```bash
kubectl delete pod load-generator
```

## 📊 Monitoring

### Watch HPA

```bash
kubectl get hpa -w
```

Output:

```
NAME                 REFERENCE                   TARGETS   MINPODS   MAXPODS   REPLICAS
report-service-hpa   Deployment/report-service   45%/50%   1         5         2
```

### Watch Pods

```bash
kubectl get pods -l app=report-service -w
```

### CPU Usage

```bash
kubectl top pods -l app=report-service
```

### HPA Details

```bash
kubectl describe hpa report-service-hpa
```

### Events

```bash
kubectl get events --sort-by=.metadata.creationTimestamp | grep HorizontalPodAutoscaler
```

## 🔍 Explore

### Modify HPA Target

Edit `hpa.yaml`, ubah `averageUtilization`:

```yaml
averageUtilization: 30 # Scale lebih agresif
```

Apply:

```bash
kubectl apply -f study-cases/03-auto-scaling/hpa.yaml
```

### Modify Min/Max Replicas

```bash
kubectl patch hpa report-service-hpa --patch '{"spec":{"minReplicas":2,"maxReplicas":10}}'
```

### Manual Scale (Override HPA)

```bash
# Delete HPA dulu
kubectl delete hpa report-service-hpa

# Manual scale
kubectl scale deployment report-service --replicas=3

# Re-apply HPA
kubectl apply -f study-cases/03-auto-scaling/hpa.yaml
```

## 🧪 Load Testing Scenarios

### Scenario 1: Light Load

```bash
for i in {1..20}; do
  curl -X POST http://$(minikube ip):30081/report \
    -H "Content-Type: application/json" \
    -d '{"items":[1,2,3],"iterations":1000000}' &
done
```

Expected: CPU ~40-60%, scale to 2 pods

### Scenario 2: Medium Load

```bash
for i in {1..50}; do
  curl -X POST http://$(minikube ip):30081/report \
    -H "Content-Type: application/json" \
    -d '{"items":[1,2,3,4,5],"iterations":2000000}' &
done
```

Expected: CPU ~70-90%, scale to 3-4 pods

### Scenario 3: Heavy Load

```bash
for i in {1..100}; do
  curl -X POST http://$(minikube ip):30081/report \
    -H "Content-Type: application/json" \
    -d '{"items":[1,2,3,4,5,6,7,8,9,10],"iterations":3000000}' &
done
```

Expected: CPU ~100%, scale to max (5 pods)

## 🧹 Cleanup

```bash
kubectl delete -f study-cases/03-auto-scaling/
```

## 🐛 Troubleshooting

### HPA Shows "unknown" Targets

```bash
# Cek metrics-server
kubectl get deployment metrics-server -n kube-system

# Cek metrics API
kubectl top nodes

# Restart metrics-server
kubectl rollout restart deployment metrics-server -n kube-system
```

### HPA Not Scaling

```bash
# Cek resource requests di deployment
kubectl get deployment report-service -o yaml | grep -A 5 resources

# Cek current CPU usage
kubectl top pods -l app=report-service

# Cek HPA events
kubectl describe hpa report-service-hpa
```

### Pods Not Ready

```bash
# Cek pod status
kubectl get pods -l app=report-service

# Cek logs
kubectl logs -l app=report-service

# Cek events
kubectl get events --sort-by=.metadata.creationTimestamp
```

## 📝 Key Takeaways

1. **HPA** scale pods berdasarkan CPU/memory usage
2. **Metrics Server** required untuk HPA
3. **Resource requests** harus di-set untuk HPA
4. **Scale up** cepat, **scale down** lambat (stabilization)
5. **CPU-intensive workload** cocok untuk testing HPA

## 🎓 Next Steps

Lanjut ke **04-persistent-storage** untuk belajar PersistentVolume & PersistentVolumeClaim.
