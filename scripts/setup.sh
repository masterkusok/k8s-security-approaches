#!/bin/sh

echo "Deploying OWASP Juice Shop..."
kubectl create namespace juiceshop || true
kubectl apply -n juiceshop -f manifests/juiceshop.yaml
echo "Juice Shop will be available at: http://localhost:3000 (after port-forward)"