# KubePress-Automation

🚀 Production-ready WordPress deployment on Kubernetes with automated setup, monitoring, and security hardening.

## Features

✅ **Kubernetes Native**: Fully containerized WordPress and MySQL
✅ **Auto-scaling**: HPA based on CPU and memory metrics
✅ **Security**: Network policies, secrets management, resource limits
✅ **Monitoring**: Prometheus and Grafana integration
✅ **Automation**: Ansible playbooks for deployment
✅ **High Availability**: Multiple replicas with LoadBalancer
✅ **Persistent Storage**: PVCs for data durability

## Prerequisites

- Kubernetes cluster (minikube, kind, or cloud provider)
- kubectl configured
- Ansible installed
- Docker (for local testing)

## Quick Start
```bash
# Clone repository
git clone <your-repo>
cd kubepress-automation

# Deploy everything
./scripts/setup.sh

# Check deployment health
./scripts/health-check.sh

# Access WordPress (for Minikube)
minikube service wordpress -n wordpress
```

## Project Structure
```
kubepress-automation/
├── k8s/                    # Kubernetes manifests
│   ├── 00-namespace.yaml
│   ├── 01-mysql.yaml
│   ├── 02-wordpress.yaml
│   └── 03-network-policies.yaml
├── ansible/                # Ansible automation
│   ├── deploy-wordpress.yaml
│   ├── inventory.ini
│   └── ansible.cfg
├── monitoring/             # Monitoring stack
│   ├── prometheus.yaml
│   └── grafana.yaml
├── scripts/               # Utility scripts
│   ├── setup.sh
│   ├── teardown.sh
│   └── health-check.sh
└── docs/                  # Documentation
    └── ARCHITECTURE.md
```

## Manual Deployment
```bash
# Deploy namespace
kubectl apply -f k8s/00-namespace.yaml

# Deploy MySQL
kubectl apply -f k8s/01-mysql.yaml

# Wait for MySQL
kubectl wait --for=condition=ready pod -l app=mysql -n wordpress --timeout=300s

# Deploy WordPress
kubectl apply -f k8s/02-wordpress.yaml

# Apply security policies
kubectl apply -f k8s/03-network-policies.yaml

# Deploy monitoring
kubectl apply -f monitoring/prometheus.yaml
kubectl apply -f monitoring/grafana.yaml
```

## Accessing Services

### WordPress
```bash
kubectl get svc wordpress -n wordpress
# For Minikube: minikube service wordpress -n wordpress
```

### Prometheus
```bash
kubectl port-forward svc/prometheus -n monitoring 9090:9090
# Access: http://localhost:9090
```

### Grafana
```bash
kubectl port-forward svc/grafana -n monitoring 3000:3000
# Access: http://localhost:3000
# Username: admin, Password: admin123
```

## Monitoring

The setup includes:
- **Prometheus**: Collecting metrics from Kubernetes and WordPress
- **Grafana**: Visualizing metrics (default login: admin/admin123)
- **HPA Metrics**: Auto-scaling based on resource usage

## Security Features

1. **Network Policies**: MySQL only accessible by WordPress pods
2. **Secrets Management**: Database credentials stored securely
3. **Resource Limits**: Prevent resource exhaustion
4. **Health Probes**: Automatic pod restart on failures

## Scaling

### Manual Scaling
```bash
kubectl scale deployment wordpress -n wordpress --replicas=5
```

### Auto-scaling (Already configured)
- Minimum: 2 replicas
- Maximum: 10 replicas
- Triggers: CPU > 70% or Memory > 80%

## Troubleshooting

### Check Pod Status
```bash
kubectl get pods -n wordpress
kubectl logs <pod-name> -n wordpress
```

### Check Events
```bash
kubectl get events -n wordpress --sort-by='.lastTimestamp'
```

### Access Pod Shell
```bash
kubectl exec -it <pod-name> -n wordpress -- bash
```

## Cleanup
```bash
./scripts/teardown.sh
```

## Extending This Project

Ideas for enhancement:
- Add Ingress controller with TLS
- Implement backup/restore procedures
- Add Redis caching layer
- Integrate CI/CD pipeline
- Add alerting with AlertManager
- Implement blue-green deployments

## Technologies Used

- **Kubernetes**: Container orchestration
- **Docker**: Containerization
- **Ansible**: Automation
- **Prometheus**: Monitoring
- **Grafana**: Visualization
- **MySQL**: Database
- **WordPress**: CMS

## Contributing

Feel free to submit issues and pull requests!

## License

MIT License
