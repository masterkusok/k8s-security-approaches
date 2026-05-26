#!/bin/bash
echo "=== Applying RBAC and Security Context ==="
echo ""

echo "1. Creating Service Account..."
kubectl apply -f manifests/security/rbac/serviceaccount.yaml

echo ""
echo "2. Applying Pod Security Standards to namespace..."
kubectl apply -f manifests/security/pod-security/namespace-pss.yaml

echo ""
echo "3. Updating JuiceShop deployment with security context..."
kubectl delete deployment juiceshop -n juiceshop --ignore-not-found
kubectl apply -f manifests/security/juiceshop-secured.yaml

echo ""
echo "Waiting for pod to be ready..."
kubectl wait --for=condition=Ready pod -l app=juiceshop -n juiceshop --timeout=120s

echo ""
echo "=== Security Configuration Applied ==="
echo "Service Account:"
kubectl get sa -n juiceshop juiceshop-sa

echo ""
echo "Pod Security Context:"
kubectl get pod -n juiceshop -l app=juiceshop -o jsonpath='{.items[0].spec.securityContext}' | jq .

echo ""
echo "Container Security Context:"
kubectl get pod -n juiceshop -l app=juiceshop -o jsonpath='{.items[0].spec.containers[0].securityContext}' | jq .
