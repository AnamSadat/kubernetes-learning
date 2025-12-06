# Kind (Kubernetes in Docker) Setup Guide

Kind adalah alternatif dari Minikube yang lebih ringan dan cepat untuk development.

## Installation

### macOS

```bash
brew install kind
```

### Linux

```bash
curl -Lo ./kind https://kind.sigs.k8s.io/dl/v0.20.0/kind-linux-amd64
chmod +x ./kind
sudo mv ./kind /usr/local/bin/kind
```

### Windows

```powershell
curl.exe -Lo kind-windows-amd64.exe https://kind.sigs.k8s.io/dl/v0.20.0/kind-windows-amd64
Move-Item .\kind-windows-amd64.exe c:\some-dir-in-your-PATH\kind.exe
```

Atau dengan Chocolatey:

```powershell
choco install kind
```

## Create Cluster

### Using Config File (Recommended)

```bash
kind create cluster --config cluster/kind-config.yaml
```

Config ini akan membuat:

- 1 control-plane node
- 2 worker nodes
- Port mappings untuk HTTP/HTTPS
- Port mappings untuk NodePort services

### Simple Cluster

```bash
kind create cluster --name k8s-learning
```

## Verify Cluster

```bash
# Check cluster
kind get clusters

# Check nodes
kubectl get nodes

# Cluster info
kubectl cluster-info --context kind-k8s-learning
```

## Install Required Components

### 1. Ingress Controller

```bash
kubectl apply -f https://raw.githubusercontent.com/kubernetes/ingress-nginx/main/deploy/static/provider/kind/deploy.yaml
```

Wait for ingress controller to be ready:

```bash
kubectl wait --namespace ingress-nginx \
  --for=condition=ready pod \
  --selector=app.kubernetes.io/component=controller \
  --timeout=90s
```

### 2. Metrics Server

```bash
kubectl apply -f https://github.com/kubernetes-sigs/metrics-server/releases/latest/download/components.yaml
```

Patch untuk development (disable TLS verification):

```bash
kubectl patch -n kube-system deployment metrics-server --type=json \
  -p '[{"op":"add","path":"/spec/template/spec/containers/0/args/-","value":"--kubelet-insecure-tls"}]'
```

Verify:

```bash
kubectl top nodes
```

## Load Images

### Load All Images

```bash
./scripts/load-to-kind.sh
```

### Load Single Image

```bash
kind load docker-image <image-name>:latest --name k8s-learning
```

### Verify Images

```bash
docker exec -it k8s-learning-control-plane crictl images
```

## Useful Commands

### Cluster Management

```bash
# List clusters
kind get clusters

# Delete cluster
kind delete cluster --name k8s-learning

# Get kubeconfig
kind get kubeconfig --name k8s-learning
```

### Access Services

Kind exposes ports via the config file. Services can be accessed via:

- **Ingress**: http://localhost (port 80)
- **NodePort**: http://localhost:30080, 30081, etc.

### Logs

```bash
# Kind cluster logs
kind export logs --name k8s-learning

# Node logs
docker logs k8s-learning-control-plane
```

## Troubleshooting

### Cluster Won't Start

```bash
# Delete and recreate
kind delete cluster --name k8s-learning
kind create cluster --config cluster/kind-config.yaml
```

### Images Not Found

```bash
# Load image
kind load docker-image <image-name>:latest --name k8s-learning

# Verify
docker exec -it k8s-learning-control-plane crictl images | grep <image-name>
```

### Ingress Not Working

```bash
# Reinstall ingress controller
kubectl delete -f https://raw.githubusercontent.com/kubernetes/ingress-nginx/main/deploy/static/provider/kind/deploy.yaml
kubectl apply -f https://raw.githubusercontent.com/kubernetes/ingress-nginx/main/deploy/static/provider/kind/deploy.yaml

# Wait for ready
kubectl wait --namespace ingress-nginx \
  --for=condition=ready pod \
  --selector=app.kubernetes.io/component=controller \
  --timeout=90s
```

### Port Already in Use

Edit `cluster/kind-config.yaml` dan ubah port mappings:

```yaml
extraPortMappings:
  - containerPort: 80
    hostPort: 8080 # Ubah dari 80 ke 8080
```

## Kind vs Minikube

| Feature         | Kind       | Minikube    |
| --------------- | ---------- | ----------- |
| Speed           | ⚡ Faster  | 🐢 Slower   |
| Resources       | 💚 Lighter | 💛 Heavier  |
| Multi-node      | ✅ Easy    | ⚠️ Complex  |
| Addons          | ❌ Manual  | ✅ Built-in |
| Production-like | ✅ Yes     | ⚠️ Less     |

**Recommendation:**

- **Kind**: Untuk CI/CD, testing, multi-node scenarios
- **Minikube**: Untuk learning, quick prototyping, built-in addons

## Next Steps

Setelah Kind cluster ready:

1. Build images: `./scripts/build-images.sh`
2. Load ke Kind: `./scripts/load-to-kind.sh`
3. Mulai study case: `cd study-cases/01-basic-deploy`

## Resources

- [Kind Documentation](https://kind.sigs.k8s.io/)
- [Kind Quick Start](https://kind.sigs.k8s.io/docs/user/quick-start/)
- [Kind Ingress](https://kind.sigs.k8s.io/docs/user/ingress/)
