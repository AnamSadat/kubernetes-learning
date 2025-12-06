# Study Case 04: Persistent Storage

## 🎯 Tujuan Pembelajaran

Memahami persistent storage di Kubernetes:

- **PersistentVolume (PV)** - Storage resource di cluster
- **PersistentVolumeClaim (PVC)** - Request storage oleh user
- **StorageClass** - Dynamic provisioning
- **Secrets** - Store sensitive data

## 📚 Konsep

### PersistentVolume (PV)

PV adalah storage resource di cluster yang di-provision oleh admin atau dynamic provisioner.

### PersistentVolumeClaim (PVC)

PVC adalah request untuk storage oleh user. PVC bind ke PV yang sesuai.

### Access Modes

- **ReadWriteOnce (RWO)** - Mount read-write oleh single node
- **ReadOnlyMany (ROX)** - Mount read-only oleh multiple nodes
- **ReadWriteMany (RWX)** - Mount read-write oleh multiple nodes

### Reclaim Policy

- **Retain** - Manual reclamation
- **Delete** - Delete volume ketika PVC dihapus
- **Recycle** - Basic scrub (deprecated)

## 🚀 Deploy

### 1. Build & Load Image

```bash
cd templates/backend/laravel-user-service
docker build -t laravel-user-service:latest .
minikube image load laravel-user-service:latest
cd ../../..
```

### 2. Deploy PV & PVC

```bash
kubectl apply -f study-cases/04-persistent-storage/mysql-pv.yaml
```

Cek status:

```bash
kubectl get pv
kubectl get pvc
```

### 3. Deploy MySQL

```bash
kubectl apply -f study-cases/04-persistent-storage/mysql.yaml
```

Tunggu MySQL ready:

```bash
kubectl get pods -l app=mysql -w
```

### 4. Deploy User Service

```bash
kubectl apply -f study-cases/04-persistent-storage/user-service.yaml
```

### 5. Cek Status

```bash
# Cek pods
kubectl get pods

# Cek PV & PVC
kubectl get pv,pvc

# Cek secrets
kubectl get secrets
```

## 🧪 Testing

### Test API

```bash
# Port forward
kubectl port-forward service/user-service 8080:80

# Register user
curl -X POST http://localhost:8080/api/register \
  -H "Content-Type: application/json" \
  -d '{
    "name": "John Doe",
    "email": "john@example.com",
    "password": "password123"
  }'

# Login
curl -X POST http://localhost:8080/api/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "john@example.com",
    "password": "password123"
  }'

# Save token
TOKEN="<token-from-login>"

# Get profile
curl http://localhost:8080/api/profile \
  -H "Authorization: Bearer $TOKEN"
```

### Test Data Persistence

1. Create some users
2. Delete MySQL pod:
   ```bash
   kubectl delete pod -l app=mysql
   ```
3. Wait for new pod to start
4. Login again - data should still exist!

### Verify Data in MySQL

```bash
# Exec into MySQL pod
kubectl exec -it $(kubectl get pod -l app=mysql -o jsonpath='{.items[0].metadata.name}') -- bash

# Login to MySQL
mysql -u user -psecret user_service_db

# Check users table
SELECT * FROM users;

# Exit
exit
exit
```

## 📊 Monitoring

### PV & PVC Status

```bash
# List PV
kubectl get pv

# List PVC
kubectl get pvc

# PV details
kubectl describe pv mysql-pv

# PVC details
kubectl describe pvc mysql-pvc
```

### Storage Usage

```bash
# SSH to Minikube
minikube ssh

# Check storage
ls -lah /mnt/data/mysql

# Exit
exit
```

### Pod Volume Mounts

```bash
kubectl describe pod -l app=mysql | grep -A 5 Mounts
```

## 🔍 Explore

### Test Data Persistence

```bash
# Create user
curl -X POST http://localhost:8080/api/register \
  -H "Content-Type: application/json" \
  -d '{"name":"Test User","email":"test@example.com","password":"password123"}'

# Delete pod
kubectl delete pod -l app=mysql

# Wait for new pod
kubectl get pods -w

# Login again (data should persist)
curl -X POST http://localhost:8080/api/login \
  -H "Content-Type: application/json" \
  -d '{"email":"test@example.com","password":"password123"}'
```

### Resize PVC (if supported)

```bash
# Edit PVC
kubectl edit pvc mysql-pvc

# Change storage size
# spec:
#   resources:
#     requests:
#       storage: 2Gi
```

### Use Dynamic Provisioning

Edit `mysql-pv.yaml`, remove PV dan ubah PVC:

```yaml
apiVersion: v1
kind: PersistentVolumeClaim
metadata:
  name: mysql-pvc
spec:
  storageClassName: standard # Minikube default
  accessModes:
    - ReadWriteOnce
  resources:
    requests:
      storage: 1Gi
```

## 🧹 Cleanup

```bash
kubectl delete -f study-cases/04-persistent-storage/

# Delete PV (jika masih ada)
kubectl delete pv mysql-pv
```

## 🐛 Troubleshooting

### PVC Stuck in Pending

```bash
# Cek PVC
kubectl describe pvc mysql-pvc

# Cek available PV
kubectl get pv

# Pastikan PV match dengan PVC requirements
```

### Pod Can't Mount Volume

```bash
# Cek pod events
kubectl describe pod -l app=mysql

# Cek PVC status
kubectl get pvc mysql-pvc

# Cek PV status
kubectl get pv mysql-pv
```

### Data Not Persisting

```bash
# Cek volume mount
kubectl describe pod -l app=mysql | grep -A 10 Volumes

# Cek di Minikube
minikube ssh
ls -lah /mnt/data/mysql
```

### MySQL Connection Error

```bash
# Cek MySQL logs
kubectl logs -l app=mysql

# Cek MySQL service
kubectl get svc mysql

# Test connection dari pod lain
kubectl run mysql-client --image=mysql:8.0 -it --rm -- \
  mysql -h mysql -u user -psecret user_service_db
```

## 📝 Key Takeaways

1. **PV** adalah storage resource, **PVC** adalah request
2. **PVC bind ke PV** yang match requirements
3. **Data persist** meskipun pod dihapus/restart
4. **Secrets** untuk store credentials
5. **hostPath** untuk development, gunakan proper storage di production

## 🎓 Next Steps

Lanjut ke **05-rolling-update** untuk belajar zero-downtime deployment.
