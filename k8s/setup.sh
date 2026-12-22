#!/usr/bin/env bash

set -euo pipefail

echo "Applying ArgoCD manifests..."
kubectl apply -k k8s/manifests/argocd --server-side --force-conflicts

echo "Waiting for ArgoCD deployments to be available..."
kubectl -n argocd wait --for=condition=Available deployment --all --timeout=300s

echo "Applying app-of-apps manifest..."
kubectl apply -f k8s/app-of-apps.yaml

echo "Bootstrap completed successfully."
