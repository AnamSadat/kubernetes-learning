# Kubernetes Learning Project

Proyek ini berisi 8 microservices (4 backend + 4 frontend) dengan berbagai tech stack untuk belajar Kubernetes secara praktis melalui study cases yang terstruktur.

## 📦 Microservices

### Backend Services

- **FastAPI Notes Service** - Python + FastAPI + MongoDB
- **Go Report Service** - Go + Stateless (untuk autoscaling)
- **Laravel User Service** - PHP + Laravel + MySQL
- **NestJS Task Service** - Node.js + NestJS + PostgreSQL

### Frontend Services

- **Next.js Task UI** - React framework untuk Task Service
- **React User UI** - React + Vite untuk User Service
- **Nuxt Report UI** - Vue framework untuk Report Service
- **Vue Notes UI** - Vue + Vite untuk Notes Service

## 🎯 Study Cases

Setiap study case fokus pada satu konsep Kubernetes:

1. **01-basic-deploy** - Deploy service pertama ke Kubernetes
2. **02-ingress-routing** - Routing HTTP dengan Ingress Controller
3. **03-auto-scaling** - Horizontal Pod Autoscaler (HPA)
4. **04-persistent-storage** - PersistentVolume & PersistentVolumeClaim
5. **05-rolling-update** - Zero-downtime deployment
6. **06-cronjob** - Scheduled jobs di Kubernetes
7. **07-monitoring** - Metrics & logging dengan Prometheus

## 🚀 Quick Start

### Prerequisites

- Docker Desktop atau Docker Engine
- Minikube (sudah terinstall)
- kubectl

### 1. Start Minikube

```bash
minikube start --cpus=4 --memory=8192
```

### 2. Enable Addons

```bash
minikube addons enable ingress
minikube addons enable metrics-server
```

### 3. Build Images

```bash
# Build semua images
./scripts/build-images.sh

# Atau build satu per satu
cd templates/backend/fastapi-notes-service
docker build -t fastapi-notes-service:latest .
```

### 4. Load Images ke Minikube

```bash
# Load semua images
./scripts/load-to-minikube.sh

# Atau load satu per satu
minikube image load fastapi-notes-service:latest
```

### 5. Mulai Study Case

```bash
cd study-cases/01-basic-deploy
kubectl apply -f .
```

## 📚 Learning Path

Ikuti study cases secara berurutan:

1. **Basic Deploy** - Pahami Deployment & Service
2. **Ingress** - Routing & load balancing
3. **Autoscaling** - Scale otomatis berdasarkan load
4. **Storage** - Persistent data untuk database
5. **Updates** - Deploy versi baru tanpa downtime
6. **CronJob** - Scheduled tasks
7. **Monitoring** - Observability & metrics

## 🛠️ Helper Scripts

- `scripts/build-images.sh` - Build semua Docker images
- `scripts/load-to-minikube.sh` - Load images ke Minikube
- `scripts/cleanup.sh` - Hapus semua resources
- `scripts/port-forward.sh` - Port forwarding untuk testing

## 📖 Dokumentasi

Setiap study case punya README.md sendiri dengan:

- Konsep yang dipelajari
- Langkah-langkah deployment
- Cara testing
- Troubleshooting

## 🔧 Useful Commands

```bash
# Cek status cluster
kubectl cluster-info
kubectl get nodes

# Cek pods
kubectl get pods -A

# Cek services
kubectl get svc -A

# Logs
kubectl logs <pod-name>

# Describe resource
kubectl describe pod <pod-name>

# Delete resources
kubectl delete -f <file.yaml>
```

## 📝 Notes

- Semua images menggunakan tag `latest` untuk development
- Untuk production, gunakan versioning yang proper
- Database credentials di study cases hanya untuk learning, jangan dipakai di production

## 🤝 Contributing

Ini adalah learning project. Feel free to modify dan experiment!

## 📄 License

MIT
