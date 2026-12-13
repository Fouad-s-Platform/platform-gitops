# Fouad's Platform — GitOps & Software Delivery

> Build. Deploy. Operate. Secure.

## Overview

This repository provides the continuous integration,
GitOps delivery, progressive deployment and software
supply chain capabilities of Fouad's Platform.

## Architecture Principles

- Git as the authoritative source of deployment state.
- Separation of continuous integration and delivery.
- Centralized, reusable CI pipelines.
- Secure and immutable application artifacts.
- Least-privilege workload identities.
- Self-service developer onboarding readiness.
- Reproducible and cost-conscious platform operations.

## Technology Stack

| Technology | Responsibility |
|---|---|
| Tekton Pipelines | Continuous integration |
| Tekton Triggers | Event-driven CI execution |
| Amazon ECR | Container image registry |
| Trivy | Vulnerability scanning |
| Syft | Software Bill of Materials |
| Cosign | Image signing and verification |
| Argo CD | GitOps continuous delivery |
| Argo Rollouts | Progressive delivery |
| Argo Workflows | Operational workflow orchestration |

## Implementation Status

Phase 4 — In progress.

## Related Repositories

- [Platform Infrastructure](https://github.com/Fouad-s-Platform/platform-infrastructure)
- [Platform Kubernetes](https://github.com/Fouad-s-Platform/platform-kubernetes)
