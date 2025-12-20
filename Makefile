.PHONY: help deploy teardown health test monitoring

help:
	@echo "KubePress-Automation Commands"
	@echo "=============================="
	@echo "make deploy     - Deploy WordPress on Kubernetes"
	@echo "make teardown   - Remove all resources"
	@echo "make health     - Check deployment health"
	@echo "make test       - Run tests"
	@echo "make monitoring - Access monitoring dashboards"

deploy:
	./scripts/setup.sh

teardown:
	./scripts/teardown.sh

health:
	./scripts/health-check.sh

test:
	./scripts/test.sh

monitoring:
	@echo "Prometheus: kubectl port-forward svc/prometheus -n monitoring 9090:9090"
	@echo "Grafana: kubectl port-forward svc/grafana -n monitoring 3000:3000"
