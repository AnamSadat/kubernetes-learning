# Study Case 07: Monitoring

## 🎯 Tujuan Pembelajaran

Memahami monitoring & observability di Kubernetes:

- **Metrics Server** - Resource metrics (CPU, Memory)
- **kubectl top** - View resource usage
- **Logs** - Application logs
- **Events** - Cluster events
- **Dashboard** - Visual monitoring

## 📚 Konsep

### Observability Pillars

1. **Metrics** - Quantitative data (CPU, memory, requests/sec)
2. **Logs** - Event records
3. **Traces** - Request flow (advanced)

### Metrics Server

Metrics Server collects resource metrics dari Kubelet dan expose via Metrics API.

### Kubernetes Dashboard

Web-based UI untuk manage dan monitor cluster.

## 🚀 Setup

### 1. Enable Metrics Server

```bash
minikube addons enable metrics-server
```

Tunggu sampai ready:

```bash
kubectl get deployment metrics-server -n kube-system
```

### 2. Enable Dashboard

```bash
minikube addons enable dashboard
```

### 3. Deploy Sample Application

```bash
# Build & load image
cd templates/backend/go-report-service
docker build -t go-report-service:latest .
minikube image load go-report-service:latest
cd ../../..

# Deploy
kubectl apply -f study-cases/07-monitoring/report-service.yaml
```

## 🧪 Monitoring

### Resource Usage

```bash
# Node metrics
kubectl top nodes

# Pod metrics
kubectl top pods

# Pod metrics (all namespaces)
kubectl top pods -A

# Pod metrics dengan containers
kubectl top pods --containers

# Sort by CPU
kubectl top pods --sort-by=cpu

# Sort by memory
kubectl top pods --sort-by=memory
```

### Logs

```bash
# Pod logs
kubectl logs <pod-name>

# Follow logs
kubectl logs -f <pod-name>

# Last 100 lines
kubectl logs <pod-name> --tail=100

# Logs from specific container
kubectl logs <pod-name> -c <container-name>

# Previous container logs (jika restart)
kubectl logs <pod-name> --previous

# Logs dari semua pods dengan label
kubectl logs -l app=report-service

# Logs dengan timestamp
kubectl logs <pod-name> --timestamps
```

### Events

```bash
# All events
kubectl get events

# Sort by time
kubectl get events --sort-by=.metadata.creationTimestamp

# Events for specific resource
kubectl get events --field-selector involvedObject.name=<pod-name>

# Watch events
kubectl get events -w
```

### Dashboard

```bash
# Open dashboard
minikube dashboard

# Get dashboard URL
minikube dashboard --url
```

Dashboard features:

- Cluster overview
- Workloads (Deployments, Pods, etc)
- Services & Ingress
- Storage
- Config & Secrets
- Logs viewer
- Resource usage graphs

## 📊 Monitoring Scenarios

### Scenario 1: Monitor Normal Operation

```bash
# Terminal 1: Watch metrics
watch -n 2 kubectl top pods -l app=report-service

# Terminal 2: Watch pods
kubectl get pods -l app=report-service -w

# Terminal 3: Follow logs
kubectl logs -f -l app=report-service
```

### Scenario 2: Monitor Under Load

```bash
# Generate load
for i in {1..100}; do
  curl -X POST http://$(minikube ip):30084/report \
    -H "Content-Type: application/json" \
    -d '{"items":[1,2,3,4,5],"iterations":3000000}' &
done

# Watch CPU usage
watch -n 1 kubectl top pods -l app=report-service
```

### Scenario 3: Debug Failing Pod

```bash
# Deploy failing pod
kubectl apply -f study-cases/07-monitoring/failing-pod.yaml

# Check status
kubectl get pods -l app=failing-app

# Describe pod
kubectl describe pod -l app=failing-app

# Check logs
kubectl logs -l app=failing-app

# Check events
kubectl get events --field-selector involvedObject.name=<pod-name>
```

## 🔍 Advanced Monitoring

### Resource Usage Over Time

```bash
# Create script to log metrics
cat > monitor.sh << 'EOF'
#!/bin/bash
while true; do
  echo "=== $(date) ==="
  kubectl top pods -l app=report-service
  echo ""
  sleep 5
done
EOF

chmod +x monitor.sh
./monitor.sh
```

### Multi-Pod Logs

```bash
# Install stern (optional)
# brew install stern  # Mac
# Or download from: https://github.com/stern/stern

# Follow logs dari multiple pods
stern report-service

# With color and timestamps
stern report-service --timestamps --color always
```

### Custom Metrics Query

```bash
# Get raw metrics
kubectl get --raw /apis/metrics.k8s.io/v1beta1/nodes

# Pod metrics
kubectl get --raw /apis/metrics.k8s.io/v1beta1/pods

# Specific pod
kubectl get --raw /apis/metrics.k8s.io/v1beta1/namespaces/default/pods/<pod-name>
```

## 📈 Monitoring Best Practices

### 1. Set Resource Requests & Limits

```yaml
resources:
  requests:
    memory: "128Mi"
    cpu: "100m"
  limits:
    memory: "256Mi"
    cpu: "500m"
```

### 2. Use Health Checks

```yaml
livenessProbe:
  httpGet:
    path: /health
    port: 8080
  initialDelaySeconds: 10
  periodSeconds: 10

readinessProbe:
  httpGet:
    path: /health
    port: 8080
  initialDelaySeconds: 5
  periodSeconds: 5
```

### 3. Structured Logging

Log dalam format JSON untuk easier parsing:

```json
{
  "timestamp": "2024-01-01T00:00:00Z",
  "level": "info",
  "message": "Request processed",
  "duration_ms": 123
}
```

### 4. Label Everything

```yaml
metadata:
  labels:
    app: report-service
    version: v1
    environment: production
    team: backend
```

## 🧹 Cleanup

```bash
kubectl delete -f study-cases/07-monitoring/
```

## 🐛 Troubleshooting

### Metrics Not Available

```bash
# Check metrics-server
kubectl get deployment metrics-server -n kube-system

# Check metrics-server logs
kubectl logs -n kube-system -l k8s-app=metrics-server

# Restart metrics-server
kubectl rollout restart deployment metrics-server -n kube-system
```

### Dashboard Not Opening

```bash
# Check dashboard pods
kubectl get pods -n kubernetes-dashboard

# Restart dashboard
minikube addons disable dashboard
minikube addons enable dashboard
```

### High Resource Usage

```bash
# Find top consumers
kubectl top pods -A --sort-by=cpu
kubectl top pods -A --sort-by=memory

# Check specific pod
kubectl describe pod <pod-name>

# Check resource limits
kubectl get pod <pod-name> -o yaml | grep -A 10 resources
```

## 📝 Key Takeaways

1. **Metrics Server** untuk resource monitoring
2. **kubectl top** untuk quick resource check
3. **kubectl logs** untuk application logs
4. **kubectl events** untuk cluster events
5. **Dashboard** untuk visual monitoring
6. **Resource requests/limits** penting untuk monitoring
7. **Health checks** untuk proactive monitoring

## 🎓 Next Steps

Selamat! Kamu sudah menyelesaikan semua study cases.

Untuk production monitoring, explore:

- **Prometheus** - Metrics collection & alerting
- **Grafana** - Visualization
- **ELK Stack** - Log aggregation
- **Jaeger** - Distributed tracing
- **Kube-state-metrics** - Cluster state metrics
