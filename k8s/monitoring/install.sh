#!/usr/bin/env bash
# Memasang Prometheus + Grafana ke namespace "monitoring".
set -euo pipefail
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo update
helm upgrade --install monitoring prometheus-community/kube-prometheus-stack \
  --namespace monitoring --create-namespace \
  -f "$(dirname "$0")/values.yaml" --wait --timeout 10m
echo
echo "Grafana    : http://<node-ip>:30300  (admin / spendwise123)"
echo "Prometheus : http://<node-ip>:30900"
echo "Minikube   : minikube service -n monitoring monitoring-grafana --url"
