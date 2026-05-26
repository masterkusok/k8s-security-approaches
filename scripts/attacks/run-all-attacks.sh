#!/bin/bash
echo "=========================================="
echo "Running All Attack Scenarios on Unsecured Cluster"
echo "=========================================="
echo ""

mkdir -p logs

echo "Attack 1: API Access Test"
./scripts/attacks/01-api-access-test.sh 2>&1 | tee logs/attack-01-api-access.log
echo ""
echo "Press Enter to continue..."
read

echo "Attack 2: Privileged Pod Test"
./scripts/attacks/02-privileged-pod-test.sh 2>&1 | tee logs/attack-02-privileged-pod.log
echo ""
echo "Press Enter to continue..."
read

echo "Attack 3: Network Access Test"
./scripts/attacks/03-network-access-test.sh 2>&1 | tee logs/attack-03-network-access.log
echo ""

echo "=========================================="
echo "All attacks completed. Check logs/ directory for details."
echo "=========================================="
