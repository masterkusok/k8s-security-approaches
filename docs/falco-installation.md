# Falco Installation Guide

## Overview
Falco is a runtime security monitoring tool that detects anomalous activity in applications.

## Installation Methods

### Method 1: Using Helm (Recommended)
```bash
# Add Falco Helm repository
helm repo add falcosecurity https://falcosecurity.github.io/charts
helm repo update

# Install Falco
helm install falco falcosecurity/falco \
  --namespace falco \
  --create-namespace \
  --set driver.kind=modern_ebpf

# Check status
kubectl get pods -n falco
```

### Method 2: Using kubectl
```bash
# Install Falco using official manifests
kubectl apply -f https://raw.githubusercontent.com/falcosecurity/deploy-kubernetes/main/kubernetes/falco/templates/daemonset.yaml
```

## Key Features Demonstrated
- Runtime threat detection
- Syscall monitoring
- Anomaly detection
- Security event logging

## Example Falco Rules
Falco would detect:
- Privileged container execution
- Unexpected network connections
- File system modifications
- Shell execution in containers
- Sensitive file access

## Monitoring Commands
```bash
# View Falco logs
kubectl logs -n falco -l app.kubernetes.io/name=falco

# Check Falco rules
kubectl get configmap -n falco
```

## Note
For this demo environment (minikube), Falco requires kernel module support.
In production, use eBPF driver for better compatibility.
