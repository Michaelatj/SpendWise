#!/usr/bin/env bash
# Deploy manual SpendWise ke cluster aktif (Minikube / Docker Desktop / kind).
set -euo pipefail
cd "$(dirname "$0")"
# metrics-server dibutuhkan HPA. Pada Minikube: minikube addons enable metrics-server
kubectl apply -k .
kubectl -n spendwise rollout status statefulset/database --timeout=300s
kubectl -n spendwise rollout status deployment/backend --timeout=300s
kubectl -n spendwise rollout status deployment/frontend --timeout=300s
kubectl -n spendwise get pods,svc,hpa
echo "Akses aplikasi: http://localhost:30080 (Docker Desktop) atau: minikube service -n spendwise frontend --url"
