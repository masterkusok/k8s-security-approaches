#!/bin/bash
echo "=== Applying Network Policies ==="
echo ""
echo "1. Applying default deny all policy..."
kubectl apply -f manifests/security/network-policies/01-default-deny.yaml

echo ""
echo "2. Allowing ingress to JuiceShop..."
kubectl apply -f manifests/security/network-policies/02-allow-juiceshop-ingress.yaml

echo ""
echo "3. Allowing egress from JuiceShop..."
kubectl apply -f manifests/security/network-policies/03-allow-juiceshop-egress.yaml

echo ""
echo "=== Network Policies Applied ==="
kubectl get networkpolicies -n juiceshop
