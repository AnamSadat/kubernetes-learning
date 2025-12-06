# Study Case 05: Rolling Update

## 🎯 Tujuan Pembelajaran

Memahami deployment strategies di Kubernetes:

- **Rolling Update** - Update tanpa downtime
- **Rollback** - Kembali ke versi sebelumnya
- **Deployment History** - Track revisions
- **Health Checks** - Readiness & Liveness probes

## 📚 Konsep

### Rolling Update

Rolling update mengganti pods secara bertahap. Pods baru dibuat sebelum pods lama dihapus, ensuring zero downtime.

### Deployment Strategy

- **maxSurge**: Jumlah pods extra yang bisa dibuat saat update
- **maxUnavailable**: Jumlah pods yang boleh unavailable saat update

### Health Checks

- **Readiness Probe**: Apakah pod siap menerima traffic
- **Liveness Probe**: Apakah pod masih hidup

## 🚀 Deploy

### 1. Build Images (v1 & v2)

```bash
# Build v1
cd templates/backend/go-report-service
docker build -t go-report-service:v1 .
minikube image load go-report-service:v1

# Build v2 (sama, tapi beda tag)
docker build -t go-report-service:v2 .
minikube image load go-report-service:v2
cd ../../..
```

### 2. Deploy v1

```bash
kubectl apply -f study-cases/05-rolling-update/report-service-v1.yaml
```

### 3. Cek Status

```bash
kubectl get pods -l app=report-service
kubectl get deployment report-service
```

## 🧪 Testing

### Test v1

```bash
# Port forward
kubectl port-forward service/report-service 8080:80

# Test
curl http://localhost:8080/health
```

### Perform Rolling Update

Terminal 1 - Watch pods:

```bash
kubectl get pods -l app=report-service -w
```

Terminal 2 - Update to v2:

```bash
kubectl apply -f study-cases/05-rolling-update/report-service-v2.yaml
```

Perhatikan:

1. Pods baru (v2) dibuat
2. Pods baru ready
3. Pods lama (v1) terminated
4. Zero downtime!

### Monitor Update

```bash
# Rollout status
kubectl rollout status deployment/report-service

# Rollout history
kubectl rollout history deployment/report-service

# Specific revision
kubectl rollout history deployment/report-service --revision=2
```

### Test During Update

```bash
# Generate traffic saat update
while true; do
  curl -s http://localhost:8080/health
  sleep 0.5
done
```

Seharusnya tidak ada error!

## 🔄 Rollback

### Rollback to Previous Version

```bash
kubectl rollout undo deployment/report-service
```

### Rollback to Specific Revision

```bash
# List revisions
kubectl rollout history deployment/report-service

# Rollback to revision 1
kubectl rollout undo deployment/report-service --to-revision=1
```

### Pause & Resume Rollout

```bash
# Pause
kubectl rollout pause deployment/report-service

# Update image
kubectl set image deployment/report-service report-service=go-report-service:v2

# Resume
kubectl rollout resume deployment/report-service
```

## 📊 Monitoring

### Watch Rollout

```bash
kubectl rollout status deployment/report-service -w
```

### Deployment Details

```bash
kubectl describe deployment report-service
```

### ReplicaSet History

```bash
kubectl get rs -l app=report-service
```

### Events

```bash
kubectl get events --sort-by=.metadata.creationTimestamp | grep report-service
```

## 🔍 Explore

### Change Update Strategy

Edit deployment:

```yaml
spec:
  strategy:
    type: RollingUpdate
    rollingUpdate:
      maxSurge: 2 # Buat 2 pods extra
      maxUnavailable: 0 # Tidak boleh ada yang down
```

Apply:

```bash
kubectl apply -f study-cases/05-rolling-update/report-service-v2.yaml
```

### Simulate Failed Update

Edit `report-service-v2.yaml`, ubah image ke yang tidak ada:

```yaml
image: go-report-service:v999 # Image tidak ada
```

Apply dan watch:

```bash
kubectl apply -f study-cases/05-rolling-update/report-service-v2.yaml
kubectl get pods -w
```

Pods baru akan stuck di `ImagePullBackOff`, tapi pods lama tetap running!

Rollback:

```bash
kubectl rollout undo deployment/report-service
```

### Test Health Checks

Edit deployment, tambahkan bad liveness probe:

```yaml
livenessProbe:
  httpGet:
    path: /nonexistent
    port: 8080
  initialDelaySeconds: 5
  periodSeconds: 5
```

Apply dan watch pods restart terus:

```bash
kubectl get pods -w
```

## 🧹 Cleanup

```bash
kubectl delete -f study-cases/05-rolling-update/
```

## 🐛 Troubleshooting

### Update Stuck

```bash
# Cek rollout status
kubectl rollout status deployment/report-service

# Cek pods
kubectl get pods -l app=report-service

# Cek events
kubectl describe deployment report-service
```

### Pods Not Ready

```bash
# Cek readiness probe
kubectl describe pod <pod-name> | grep -A 10 Readiness

# Cek logs
kubectl logs <pod-name>
```

### Rollback Failed

```bash
# Cek history
kubectl rollout history deployment/report-service

# Force delete pods
kubectl delete pod -l app=report-service --force --grace-period=0

# Re-apply v1
kubectl apply -f study-cases/05-rolling-update/report-service-v1.yaml
```

## 📝 Key Takeaways

1. **Rolling update** ensures zero downtime
2. **maxSurge & maxUnavailable** control update speed
3. **Readiness probe** prevents traffic to unready pods
4. **Liveness probe** restarts unhealthy pods
5. **Rollback** mudah dengan `kubectl rollout undo`

## 🎓 Next Steps

Lanjut ke **06-cronjob** untuk belajar scheduled jobs di Kubernetes.
