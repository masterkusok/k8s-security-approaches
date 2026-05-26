#!/bin/bash
echo "=== Running kube-bench CIS Kubernetes Benchmark ==="
kubectl apply -f https://raw.githubusercontent.com/aquasecurity/kube-bench/main/job.yaml
echo "Waiting for kube-bench job to complete..."
sleep 10
kubectl wait --for=condition=complete --timeout=60s job/kube-bench
echo ""
echo "=== kube-bench Results ==="
kubectl logs job/kube-bench
echo ""
echo "Cleaning up..."
kubectl delete job kube-bench
