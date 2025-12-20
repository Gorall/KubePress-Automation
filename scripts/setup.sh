#!/bin/bash
set -e

echo "🚀 KubePress-Automation Setup"
echo "================================"

# Check prerequisites
echo "Checking prerequisites..."
command -v kubectl >/dev/null 2>&1 || { echo "❌ kubectl not found"; exit 1; }
command -v ansible-playbook >/dev/null 2>&1 || { echo "❌ ansible not found"; exit 1; }

# Check if kubectl can connect to cluster
if ! kubectl cluster-info &>/dev/null; then
    echo "❌ Cannot connect to Kubernetes cluster"
    echo "Please ensure minikube is running: minikube start"
    exit 1
fi

echo "✅ Prerequisites met"

# Deploy WordPress
echo ""
echo "Deploying WordPress on Kubernetes..."
cd ansible
ansible-playbook deploy-wordpress.yaml

echo ""
echo "✅ Deployment complete!"
echo ""
echo "Access information:"
echo "==================="
echo "WordPress: kubectl get svc wordpress -n wordpress"
echo "Prometheus: kubectl get svc prometheus -n monitoring"
echo "Grafana: kubectl get svc grafana -n monitoring"
echo ""
echo "For Minikube, use: minikube service wordpress -n wordpress"
