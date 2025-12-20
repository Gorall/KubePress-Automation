# KubePress-Automation Architecture

## Overview
This project deploys WordPress on Kubernetes with production-ready features including auto-scaling, monitoring, and security hardening.

## Components

### 1. WordPress Layer
- **Deployment**: 2 replica minimum, scales to 10 based on CPU/memory
- **Storage**: Persistent volume for wp-content
- **Resources**: 256Mi-512Mi memory, 250m-500m CPU per pod

### 2. MySQL Layer
- **Deployment**: Single replica with persistent storage
- **Storage**: 5Gi PVC for database
- **Security**: Credentials stored in Kubernetes secrets

### 3. Networking
- **Service**: LoadBalancer type for external access
- **Network Policies**: Restricts MySQL access to WordPress pods only
- **Egress Control**: WordPress can access MySQL and external HTTPS

### 4. Auto-scaling
- **HPA**: Scales based on CPU (70%) and memory (80%)
- **Min replicas**: 2
- **Max replicas**: 10

### 5. Monitoring
- **Prometheus**: Metrics collection and storage
- **Grafana**: Visualization dashboards
- **Metrics**: Pod, node, and application metrics

## Security Features
1. Network segmentation with NetworkPolicies
2. Secrets management for credentials
3. Resource limits to prevent resource exhaustion
4. Readiness and liveness probes
5. Pod security context (can be enhanced)

## High Availability
- Multiple WordPress replicas
- Persistent storage for data durability
- Auto-healing with Kubernetes controllers
- LoadBalancer for traffic distribution
