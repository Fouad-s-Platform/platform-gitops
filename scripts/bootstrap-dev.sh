#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")/.."

ARGOCD_VERSION="10.20.9"

# Verify Kubernetes prerequisites
kubectl wait --for=condition=Accepted \
  gatewayclass/istio --timeout=120s

kubectl wait --for=condition=Available \
  apiservice/v1beta1.metrics.k8s.io --timeout=120s

# Configure Argo CD Helm repository
helm repo add argo \
  https://argoproj.github.io/argo-helm \
  --force-update

helm repo update argo

# Install Argo CD
helm upgrade --install argocd argo/argo-cd \
  --version "$ARGOCD_VERSION" \
  --namespace argocd \
  --create-namespace \
  --values components/argocd/values.yaml \
  --wait --timeout 10m

# Verify Argo CD CRDs
kubectl wait --for=condition=Established \
  crd/applications.argoproj.io \
  crd/appprojects.argoproj.io \
  --timeout=120s

# Configure AppProject security boundaries
kubectl apply -f argocd/projects/platform.yaml
kubectl apply -f argocd/projects/default.yaml
kubectl apply -f argocd/projects/payments.yaml

# Bootstrap the App-of-Apps hierarchy
kubectl apply -f bootstrap/root-application.yaml

# Wait for root Application reconciliation
kubectl wait \
  --for=jsonpath='{.status.sync.status}'=Synced \
  application/platform-dev \
  -n argocd --timeout=300s

# Wait for foundation Application creation
kubectl wait --for=create \
  application/kubernetes-foundation \
  -n argocd --timeout=300s

# Wait for foundation synchronization
kubectl wait \
  --for=jsonpath='{.status.sync.status}'=Synced \
  application/kubernetes-foundation \
  -n argocd --timeout=300s

kubectl wait \
  --for=jsonpath='{.status.health.status}'=Healthy \
  application/kubernetes-foundation \
  -n argocd --timeout=300s

# Verify shared Gateway readiness
kubectl wait --for=condition=Programmed \
  gateway/platform-gateway \
  -n platform-ingress --timeout=120s

kubectl get applications -n argocd

echo "GitOps platform bootstrap completed successfully."
