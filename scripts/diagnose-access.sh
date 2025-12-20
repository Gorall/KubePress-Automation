#!/bin/bash

echo "=== 1. Pod Status ==="
kubectl get pods -n wordpress -o wide

echo -e "\n=== 2. Service Details ==="
kubectl get svc wordpress -n wordpress -o wide

echo -e "\n=== 3. Endpoints ==="
kubectl get endpoints wordpress -n wordpress

echo -e "\n=== 4. Testing WordPress Response ==="
WP_POD=$(kubectl get pod -n wordpress -l app=wordpress -o jsonpath='{.items[0].metadata.name}')
if [ ! -z "$WP_POD" ]; then
    echo "Testing from inside pod..."
    kubectl exec -n wordpress $WP_POD -- curl -s -I localhost:80 | head -5
else
    echo "No WordPress pod found!"
fi

echo -e "\n=== 5. Recent Events ==="
kubectl get events -n wordpress --sort-by='.lastTimestamp' | tail -5

echo -e "\n=== 6. Minikube IP ==="
minikube ip

echo -e "\n=== 7. Service URL ==="
kubectl get svc wordpress -n wordpress -o jsonpath='{.status.loadBalancer.ingress[0].ip}'
NODEPORT=$(kubectl get svc wordpress -n wordpress -o jsonpath='{.spec.ports[0].nodePort}')
MINIKUBE_IP=$(minikube ip)
echo "Access URL: http://${MINIKUBE_IP}:${NODEPORT}"
