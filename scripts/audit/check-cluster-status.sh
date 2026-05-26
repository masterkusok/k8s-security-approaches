#!/bin/bash
echo "=== Kubernetes Cluster Status ==="
echo ""
echo "--- Nodes ---"
kubectl get nodes -o wide
echo ""
echo "--- Namespaces ---"
kubectl get namespaces
echo ""
echo "--- All Pods ---"
kubectl get pods -A
echo ""
echo "--- JuiceShop Details ---"
kubectl get all -n juiceshop
echo ""
echo "--- JuiceShop Pod Security Context ---"
kubectl get pod -n juiceshop -o jsonpath='{.items[0].spec.containers[0].securityContext}' | jq .
echo ""
echo "--- JuiceShop Service Account ---"
kubectl get pod -n juiceshop -o jsonpath='{.items[0].spec.serviceAccountName}'
echo ""
