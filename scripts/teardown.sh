#!/bin/bash
set -e

echo "🗑️  Tearing down KubePress-Automation"
echo "======================================"

kubectl delete namespace wordpress --ignore-not-found=true
kubectl delete namespace monitoring --ignore-not-found=true

echo "✅ Cleanup complete!"
