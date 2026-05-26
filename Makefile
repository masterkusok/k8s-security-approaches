setup:
	./scripts/setup.sh

port-forward:
	kubectl port-forward -n juiceshop svc/juiceshop 3000:3000

# Security setup
apply-security:
	./scripts/security/apply-network-policies.sh
	./scripts/security/apply-rbac-security.sh
	kubectl apply -f manifests/security/kyverno-policies/

# Audit and scanning
audit:
	./scripts/audit/check-cluster-status.sh
	./scripts/audit/run-kube-bench.sh

scan:
	./scripts/audit/scan-images-trivy.sh

# Attack simulations
attack-unsecured:
	./scripts/attacks/run-all-attacks.sh

attack-test:
	@echo "Testing attacks on secured cluster..."
	@echo "1. Privileged pod (should fail):"
	-kubectl apply -f manifests/attacks/privileged-pod.yaml
	@echo ""
	@echo "2. Network access test:"
	./scripts/attacks/03-network-access-test.sh