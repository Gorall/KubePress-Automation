#!/bin/bash

echo "🏥 KubePress Health Check"
echo "=========================="

echo ""
echo "WordPress Pods:"
kubectl get pods -n wordpress

echo ""
echo "WordPress HPA:"
kubectl get hpa -n wordpress

echo ""
echo "Monitoring Pods:"
kubectl get pods -n monitoring

echo ""
echo "WordPress Service:"
kubectl get svc wordpress -n wordpress

echo ""
echo "Network Policies:"
kubectl get networkpolicies -n wordpress
