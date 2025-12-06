# kubectl Cheat Sheet

## Cluster Info

```bash
# Cluster info
kubectl cluster-info

# Cluster version
kubectl version

# Get nodes
kubectl get nodes

# Node details
kubectl describe node <node-name>
```

## Pods

```bash
# List pods (current namespace)
kubectl get pods

# List pods (all namespaces)
kubectl get pods -A
kubectl get pods --all-namespaces

# Pod details
kubectl describe pod <pod-name>

# Pod logs
kubectl logs <pod-name>

# Follow logs
kubectl logs -f <pod-name>

# Previous logs (jika pod restart)
kubectl logs <pod-name> --previous

# Logs dari specific container
kubectl logs <pod-name> -c <container-name>

# Execute command di pod
kubectl exec <pod-name> -- <command>

# Interactive shell
kubectl exec -it <pod-name> -- /bin/sh
kubectl exec -it <pod-name> -- /bin/bash

# Delete pod
kubectl delete pod <pod-name>
```

## Deployments

```bash
# List deployments
kubectl get deployments
kubectl get deploy

# Deployment details
kubectl describe deployment <deployment-name>

# Scale deployment
kubectl scale deployment <deployment-name> --replicas=3

# Update image
kubectl set image deployment/<deployment-name> <container-name>=<new-image>

# Rollout status
kubectl rollout status deployment/<deployment-name>

# Rollout history
kubectl rollout history deployment/<deployment-name>

# Rollback
kubectl rollout undo deployment/<deployment-name>

# Rollback ke revision tertentu
kubectl rollout undo deployment/<deployment-name> --to-revision=2

# Delete deployment
kubectl delete deployment <deployment-name>
```

## Services

```bash
# List services
kubectl get services
kubectl get svc

# Service details
kubectl describe service <service-name>

# Delete service
kubectl delete service <service-name>
```

## ConfigMaps & Secrets

```bash
# List configmaps
kubectl get configmaps
kubectl get cm

# ConfigMap details
kubectl describe configmap <configmap-name>

# Create configmap from file
kubectl create configmap <name> --from-file=<file-path>

# List secrets
kubectl get secrets

# Secret details
kubectl describe secret <secret-name>

# Create secret
kubectl create secret generic <name> --from-literal=key=value
```

## Namespaces

```bash
# List namespaces
kubectl get namespaces
kubectl get ns

# Create namespace
kubectl create namespace <namespace-name>

# Set default namespace
kubectl config set-context --current --namespace=<namespace-name>

# Delete namespace
kubectl delete namespace <namespace-name>
```

## Apply & Delete Resources

```bash
# Apply dari file
kubectl apply -f <file.yaml>

# Apply dari directory
kubectl apply -f <directory>/

# Apply dari URL
kubectl apply -f https://example.com/manifest.yaml

# Delete dari file
kubectl delete -f <file.yaml>

# Delete all resources dengan label
kubectl delete all -l app=myapp
```

## Labels & Selectors

```bash
# Show labels
kubectl get pods --show-labels

# Filter by label
kubectl get pods -l app=myapp
kubectl get pods -l environment=production

# Add label
kubectl label pod <pod-name> environment=production

# Remove label
kubectl label pod <pod-name> environment-

# Update label
kubectl label pod <pod-name> environment=staging --overwrite
```

## Port Forwarding

```bash
# Forward pod port
kubectl port-forward <pod-name> 8080:80

# Forward service port
kubectl port-forward service/<service-name> 8080:80

# Forward deployment port
kubectl port-forward deployment/<deployment-name> 8080:80

# Listen on all interfaces
kubectl port-forward --address 0.0.0.0 <pod-name> 8080:80
```

## Resource Usage

```bash
# Node resources
kubectl top nodes

# Pod resources
kubectl top pods

# Pod resources (all namespaces)
kubectl top pods -A

# Pod resources dengan containers
kubectl top pods --containers
```

## Events

```bash
# List events
kubectl get events

# Sort by timestamp
kubectl get events --sort-by=.metadata.creationTimestamp

# Watch events
kubectl get events --watch
```

## Context & Config

```bash
# List contexts
kubectl config get-contexts

# Current context
kubectl config current-context

# Switch context
kubectl config use-context <context-name>

# View config
kubectl config view
```

## Debugging

```bash
# Describe resource
kubectl describe <resource-type> <resource-name>

# Get YAML
kubectl get <resource-type> <resource-name> -o yaml

# Get JSON
kubectl get <resource-type> <resource-name> -o json

# Wide output (more columns)
kubectl get pods -o wide

# Custom columns
kubectl get pods -o custom-columns=NAME:.metadata.name,STATUS:.status.phase

# Run temporary pod for debugging
kubectl run debug --image=busybox -it --rm -- sh

# Run curl pod
kubectl run curl --image=curlimages/curl -it --rm -- sh
```

## Ingress

```bash
# List ingress
kubectl get ingress
kubectl get ing

# Ingress details
kubectl describe ingress <ingress-name>

# Delete ingress
kubectl delete ingress <ingress-name>
```

## PersistentVolumes & Claims

```bash
# List PV
kubectl get pv

# List PVC
kubectl get pvc

# PVC details
kubectl describe pvc <pvc-name>

# Delete PVC
kubectl delete pvc <pvc-name>
```

## Jobs & CronJobs

```bash
# List jobs
kubectl get jobs

# List cronjobs
kubectl get cronjobs

# Create job from cronjob
kubectl create job <job-name> --from=cronjob/<cronjob-name>

# Delete job
kubectl delete job <job-name>
```

## HPA (Horizontal Pod Autoscaler)

```bash
# List HPA
kubectl get hpa

# HPA details
kubectl describe hpa <hpa-name>

# Create HPA
kubectl autoscale deployment <deployment-name> --cpu-percent=70 --min=1 --max=10

# Delete HPA
kubectl delete hpa <hpa-name>
```

## Useful Aliases

Tambahkan ke `.bashrc` atau `.zshrc`:

```bash
alias k='kubectl'
alias kgp='kubectl get pods'
alias kgs='kubectl get svc'
alias kgd='kubectl get deployments'
alias kga='kubectl get all'
alias kaf='kubectl apply -f'
alias kdf='kubectl delete -f'
alias kl='kubectl logs'
alias kex='kubectl exec -it'
alias kdesc='kubectl describe'
```

## Tips

1. **Gunakan `-o wide`** untuk info lebih detail
2. **Gunakan `--watch`** untuk monitor perubahan real-time
3. **Gunakan `--dry-run=client -o yaml`** untuk generate YAML
4. **Gunakan `kubectl explain`** untuk dokumentasi resource
5. **Gunakan tab completion** untuk autocomplete commands

## Next Steps

- Pelajari Helm untuk package management
- Pelajari Kustomize untuk configuration management
- Pelajari kubectl plugins dengan Krew
