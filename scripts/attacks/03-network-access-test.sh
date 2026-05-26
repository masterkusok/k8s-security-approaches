#!/bin/bash
echo "=== Attack 3: Testing Network Access Without Network Policies ==="
echo ""
echo "Creating test pod in default namespace..."
kubectl run nettest-pod --image=busybox:latest --restart=Never -- sleep 3600

echo "Waiting for pod to be ready..."
kubectl wait --for=condition=Ready pod/nettest-pod --timeout=60s

echo ""
echo "--- Testing network connectivity ---"
JUICESHOP_IP=$(kubectl get svc -n juiceshop juiceshop -o jsonpath='{.spec.clusterIP}')
echo "JuiceShop ClusterIP: $JUICESHOP_IP"

echo ""
echo "1. Can we reach JuiceShop from default namespace?"
kubectl exec nettest-pod -- wget -q -O- --timeout=5 http://$JUICESHOP_IP:3000 2>&1 | head -20

echo ""
echo "2. Can we reach Kubernetes API?"
kubectl exec nettest-pod -- wget -q -O- --no-check-certificate --timeout=5 https://kubernetes.default.svc/api 2>&1 | head -10

echo ""
echo "3. Testing DNS resolution:"
kubectl exec nettest-pod -- nslookup juiceshop.juiceshop.svc.cluster.local

echo ""
echo "Cleanup..."
kubectl delete pod nettest-pod
