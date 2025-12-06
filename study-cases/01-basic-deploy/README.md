# Study Case 01: Basic Deployment

## 🎯 Tujuan Pembelajaran

Memahami konsep dasar Kubernetes:

- **Deployment** - Mengelola replicas dan pods
- **Service** - Expose aplikasi ke network
- **Pod** - Unit terkecil di Kubernetes

## 📚 Konsep

### Deployment

Deployment mengelola ReplicaSet dan Pods. Kamu define berapa replicas yang diinginkan, Kubernetes akan maintain jumlah tersebut.

### Service

Service adalah abstraksi untuk expose aplikasi. Ada beberapa tipe:

- **ClusterIP** - Internal only (default)
- **NodePort** - Expose via node port (30000-32767)
- **LoadBalancer** - External load balancer

### Pod

Pod adalah unit terkecil yang bisa di-deploy. Biasanya berisi 1 container, tapi bisa lebih.

## 🚀 Deploy

### 1. Pastikan Minikube Running

```bash
minikube status
```

Jika belum running:

```bash
minikube start --cpus=4 --memory=8192
```

### 2. Build & Load Image

```bash
# Build image
cd templates/backend/fastapi-notes-service
docker build -t fastapi-notes-service:latest .
cd ../../..

# Load ke Minikube
minikube image load fastapi-notes-service:latest
```

### 3. Deploy MongoDB

```bash
kubectl apply -f study-cases/01-basic-deploy/mongodb.yaml
```

Tunggu sampai MongoDB ready:

```bash
kubectl get pods -w
# Tunggu sampai STATUS = Running
```

### 4. Deploy FastAPI Notes Service

```bash
kubectl apply -f study-cases/01-basic-deploy/notes-service.yaml
```

### 5. Cek Status

```bash
# Cek pods
kubectl get pods

# Cek services
kubectl get svc

# Cek deployments
kubectl get deployments
```

## 🧪 Testing

### Option 1: Port Forward

```bash
kubectl port-forward service/notes-service 8080:80
```

Buka browser: http://localhost:8080/docs

### Option 2: Minikube Service

```bash
minikube service notes-service
```

### Option 3: NodePort Manual

```bash
# Get Minikube IP
minikube ip

# Get NodePort
kubectl get svc notes-service -o jsonpath='{.spec.ports[0].nodePort}'

# Access: http://<minikube-ip>:<nodeport>/docs
```

### Test API

```bash
# Health check
curl http://localhost:8080/health

# Create note
curl -X POST http://localhost:8080/notes \
  -H "Content-Type: application/json" \
  -d '{
    "title": "My First Note",
    "content": "Hello Kubernetes!",
    "tags": ["k8s", "learning"]
  }'

# Get all notes
curl http://localhost:8080/notes

# Get stats
curl http://localhost:8080/stats
```

## 📊 Monitoring

```bash
# Watch pods
kubectl get pods -w

# Logs
kubectl logs -f deployment/notes-service

# Describe pod
kubectl describe pod <pod-name>

# Events
kubectl get events --sort-by=.metadata.creationTimestamp
```

## 🔍 Explore

### Lihat Pod Details

```bash
kubectl get pods
kubectl describe pod <pod-name>
```

### Exec ke Pod

```bash
kubectl exec -it <pod-name> -- /bin/sh
```

### Scale Replicas

```bash
# Scale up
kubectl scale deployment notes-service --replicas=3

# Cek pods
kubectl get pods

# Scale down
kubectl scale deployment notes-service --replicas=1
```

## 🧹 Cleanup

```bash
kubectl delete -f study-cases/01-basic-deploy/
```

Atau:

```bash
kubectl delete deployment notes-service
kubectl delete deployment mongodb
kubectl delete service notes-service
kubectl delete service mongodb
```

## 🐛 Troubleshooting

### Pod Stuck di Pending

```bash
kubectl describe pod <pod-name>
```

Cek bagian Events untuk error message.

### Image Pull Error

```bash
# Pastikan image ada di Minikube
minikube image ls | grep fastapi-notes-service

# Load ulang jika perlu
minikube image load fastapi-notes-service:latest
```

### CrashLoopBackOff

```bash
# Cek logs
kubectl logs <pod-name>

# Cek previous logs
kubectl logs <pod-name> --previous
```

### Service Not Accessible

```bash
# Cek service
kubectl get svc notes-service

# Cek endpoints
kubectl get endpoints notes-service

# Pastikan pods running
kubectl get pods -l app=notes-service
```

## 📝 Key Takeaways

1. **Deployment** mengelola pods dan replicas
2. **Service** expose aplikasi ke network
3. **Labels & Selectors** menghubungkan Service ke Pods
4. **imagePullPolicy: Never** untuk local images di Minikube
5. **NodePort** untuk akses dari luar cluster

## 🎓 Next Steps

Lanjut ke **02-ingress-routing** untuk belajar routing HTTP dengan Ingress Controller.
