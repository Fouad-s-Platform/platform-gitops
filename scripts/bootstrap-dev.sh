#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")/.."

ARGOCD_VERSION="10.20.9"

helm repo add argo \
  https://argoproj.github.io/argo-helm \
  --force-update

helm repo update argo

helm upgrade --install argocd argo/argo-cd \
  --version "$ARGOCD_VERSION" \
  --namespace argocd \
  --create-namespace \
  --values components/argocd/values.yaml \
  --wait \
  --timeout 10m
