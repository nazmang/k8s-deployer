# k8s-deployer [![Build and Push Docker Image](https://github.com/nazmang/k8s-deployer/actions/workflows/build.yml/badge.svg)](https://github.com/nazmang/k8s-deployer/actions/workflows/build.yml)

A universal Docker image containing all necessary tools for Kubernetes deployments and operations.

## Overview

This Docker image provides a comprehensive set of tools for Kubernetes deployments, CI/CD pipelines, and infrastructure management. It's based on Alpine Linux for a lightweight footprint while including all essential Kubernetes and DevOps tools.

## Included Tools

- **kubectl** - Kubernetes command-line tool
- **helm** - Kubernetes package manager
- **kustomize** - Kubernetes native configuration management
- **docker-cli** - Docker command-line interface
- **docker-compose** - Docker Compose for multi-container applications
- **git** - Version control system
- **jq** - JSON processor
- **yq** - YAML processor
- **curl** - HTTP client
- **bash** - Shell interpreter
- **openssh-client** - SSH client for Git operations
- **gettext** - Template substitution utilities (envsubst)
- **make** - Build automation tool

## Quick Start

### Pull the Image

```bash
docker pull nazman/k8s-deployer:latest
```

### Run the Container

```bash
docker run -it --rm nazman/k8s-deployer:latest
```

### Use in CI/CD Pipelines

```yaml
jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Deploy to Kubernetes
        run: |
          docker run --rm \
            -v $PWD:/workspace \
            -w /workspace \
            nazman/k8s-deployer:latest \
            kubectl apply -f manifests/
```

## Building Locally

### Prerequisites

- Docker installed and running
- Make (optional, but recommended)

### Build Commands

```bash
# Build the image
make build

# Build with custom version
make build VERSION=1.0.0

# Build and push to registry
make build-push

# Build multi-platform image (amd64/arm64) and push
make buildx-push

# Test installed tools
make test

# Clean up local image
make clean
```

### Manual Build

```bash
docker build -t nazman/k8s-deployer:latest .
```

## Multi-Platform Builds

The image supports multiple architectures:
- `linux/amd64`
- `linux/arm64`

To build for multiple platforms, use Docker Buildx:

```bash
docker buildx build \
  --platform linux/amd64,linux/arm64 \
  --tag nazman/k8s-deployer:latest \
  --push \
  .
```

Or use the Makefile:

```bash
make buildx-push
```

## GitHub Actions CI/CD

This repository includes a GitHub Actions workflow that automatically builds and pushes the Docker image on:

- Push to `main` or `master` branch
- Creation of version tags (e.g., `v1.0.0`)
- Pull requests (build only, no push)
- Manual workflow dispatch

### Setup

1. Add the following secrets to your GitHub repository:
   - `DOCKER_HUB_USERNAME` - Your Docker Hub username
   - `DOCKER_HUB_TOKEN` - Your Docker Hub access token

2. The workflow will automatically:
   - Build multi-platform images (amd64/arm64)
   - Tag images appropriately based on branch/tag
   - Push to Docker Hub
   - Use GitHub Actions cache for faster builds

## Usage Examples

### Kubernetes Deployment

```bash
docker run --rm \
  -v ~/.kube:/root/.kube:ro \
  nazman/k8s-deployer:latest \
  kubectl apply -f deployment.yaml
```

### Helm Chart Deployment

```bash
docker run --rm \
  -v ~/.kube:/root/.kube:ro \
  -v $(pwd):/workspace \
  -w /workspace \
  nazman/k8s-deployer:latest \
  helm upgrade --install my-app ./chart
```

### Kustomize Build

```bash
docker run --rm \
  -v $(pwd):/workspace \
  -w /workspace \
  nazman/k8s-deployer:latest \
  kustomize build overlays/production | kubectl apply -f -
```

### YAML Processing

```bash
docker run --rm \
  -v $(pwd):/workspace \
  -w /workspace \
  nazman/k8s-deployer:latest \
  yq eval '.spec.replicas = 3' deployment.yaml
```

## Image Tags

- `latest` - Latest stable build from main branch
- `v1.0.0` - Specific version tags
- `main-<sha>` - Builds from main branch with commit SHA
- `pr-<number>` - Pull request builds (not pushed)

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

