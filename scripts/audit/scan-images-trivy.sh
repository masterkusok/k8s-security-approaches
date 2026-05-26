#!/bin/bash
echo "=== Trivy Image Vulnerability Scanning ==="
echo ""
echo "Scanning JuiceShop image..."
trivy image --severity HIGH,CRITICAL bkimminich/juice-shop:latest

echo ""
echo "Scanning for all severities..."
trivy image bkimminich/juice-shop:latest --format table

echo ""
echo "Scan complete. Check logs/trivy-juiceshop-scan.log for details"
